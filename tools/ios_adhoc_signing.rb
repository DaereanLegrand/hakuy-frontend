#!/usr/bin/env ruby
# frozen_string_literal: true

# TEMPORARY ad-hoc signing bridge (2026-09).
#
# The Apple Developer account (team G4Z4T2RXP8) is currently BLOCKED while the
# membership migrates to an organization, so no provisioning profile exists for
# the rebranded bundle id com.qallariy.hakuy (the profiles on this Mac are still
# issued for the pre-rebrand com.qallariy.juega / com.qallariy.samay).
#
# Until Apple reissues the Hakuy certificate + Ad Hoc profile, `make build
# TARGET=ios-adhoc` transiently builds under the LEGACY identity:
#   bundle id com.qallariy.juega + the installed "Juega-Adhoc" profile.
#
# `apply` backs up the tracked pbxproj, patches the Runner target to the legacy
# identity, resolves the installed profile UUID and prints it (stdout, single
# line) for the Fastfile. `restore` puts the backup back — the Makefile traps it
# so the tracked rebranded state is never left modified.
#
# Once Apple restores the account: issue a Hakuy Ad Hoc profile + distribution
# cert, then set IOS_ADHOC_BUNDLE_ID=com.qallariy.hakuy and
# IOS_ADHOC_PROFILE="<new profile name>" (and drop this bridge).
require "fileutils"
require "shellwords"
require "xcodeproj"

PROJECT = "ios/Runner.xcodeproj"
BACKUP = "/tmp/juega-adhoc-pbxproj.bak"

BUNDLE_ID = ENV.fetch("IOS_ADHOC_BUNDLE_ID", "com.qallariy.juega")
PROFILE_NAME = ENV.fetch("IOS_ADHOC_PROFILE", "Juega-Adhoc")
TEAM = ENV.fetch("IOS_ADHOC_TEAM", "G4Z4T2RXP8")

PROFILE_DIRS = [
  File.expand_path("~/Library/Developer/Xcode/UserData/Provisioning Profiles"),
  File.expand_path("~/Library/MobileDevice/Provisioning Profiles")
].freeze

# Find the newest installed profile whose Name matches and whose App ID is
# "<TEAM>.<BUNDLE_ID>" (a profile's App ID must match the app's bundle id).
def resolve_profile_uuid
  candidates = []
  PROFILE_DIRS.each do |dir|
    next unless Dir.exist?(dir)
    Dir.glob(File.join(dir, "*.mobileprovision")).each do |path|
      plist = `security cms -D -i #{path.shellescape} 2>/dev/null`
      next if plist.empty?
      name = plist[/<key>Name<\/key>\s*<string>(.*?)<\/string>/m, 1]
      app_id = plist[/<key>application-identifier<\/key>\s*<string>(.*?)<\/string>/m, 1]
      uuid = plist[/<key>UUID<\/key>\s*<string>(.*?)<\/string>/m, 1]
      next unless name == PROFILE_NAME
      next unless app_id.to_s == "#{TEAM}.#{BUNDLE_ID}"
      next if uuid.to_s.empty?
      candidates << [File.mtime(path), uuid, path]
    end
  end
  abort "❌  No installed provisioning profile named '#{PROFILE_NAME}' for '#{TEAM}.#{BUNDLE_ID}'. " \
        "Install one (Xcode/Developer portal) or set IOS_ADHOC_PROFILE/IOS_ADHOC_BUNDLE_ID." if candidates.empty?
  candidates.max_by(&:first)[1]
end

def apply
  uuid = resolve_profile_uuid
  FileUtils.cp("#{PROJECT}/project.pbxproj", BACKUP) unless File.exist?(BACKUP)
  project = Xcodeproj::Project.open(PROJECT)
  target = project.targets.find { |t| t.name == "Runner" }
  abort "Runner target not found in #{PROJECT}" unless target
  target.build_configurations.each do |config|
    config.build_settings["PRODUCT_BUNDLE_IDENTIFIER"] = BUNDLE_ID
    config.build_settings["DEVELOPMENT_TEAM"] = TEAM
    config.build_settings["DEVELOPMENT_TEAM[sdk=iphoneos*]"] = TEAM
    config.build_settings["CODE_SIGN_STYLE"] = "Manual"
    config.build_settings["CODE_SIGN_IDENTITY"] = "Apple Distribution"
    config.build_settings["CODE_SIGN_IDENTITY[sdk=iphoneos*]"] = "Apple Distribution"
    config.build_settings["PROVISIONING_PROFILE_SPECIFIER"] = ""
    config.build_settings["PROVISIONING_PROFILE_SPECIFIER[sdk=iphoneos*]"] = uuid
  end
  project.save
  warn "patched #{PROJECT}: bundle=#{BUNDLE_ID} team=#{TEAM} profile=#{PROFILE_NAME} (#{uuid})"
  puts uuid
end

def restore
  if File.exist?(BACKUP)
    FileUtils.cp(BACKUP, "#{PROJECT}/project.pbxproj")
    FileUtils.rm_f(BACKUP)
    warn "restored #{PROJECT}/project.pbxproj"
  else
    warn "no backup at #{BACKUP} — nothing to restore"
  end
end

case ARGV[0]
when "apply" then apply
when "restore" then restore
else abort "usage: ios_adhoc_signing.rb apply | restore"
end
