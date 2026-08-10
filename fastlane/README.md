fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## iOS

### ios adhoc_local

```sh
[bundle exec] fastlane ios adhoc_local
```

Build ad-hoc IPA locally (no upload)

### ios adhoc_testflight

```sh
[bundle exec] fastlane ios adhoc_testflight
```

Build IPA (app-store export method, TestFlight-ready) and upload to TestFlight

### ios release_local

```sh
[bundle exec] fastlane ios release_local
```

Build app-store IPA locally (no upload)

### ios release_appstore

```sh
[bundle exec] fastlane ios release_appstore
```

Build app-store IPA and upload to App Store Connect

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).
