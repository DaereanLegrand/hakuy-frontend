# Device Interaction Guide (Xcode MCP) — verified

How to drive the iOS Simulator from an agent. Every command below was verified
working on this project. The current device is **iPhone 18 Pro**
(`329DD27E-D89D-435A-AFAE-550ECA3CED61`, iOS 27); older notes were captured on an
iPhone 17 Pro / iPhone 11.

> TL;DR: press a `sender keyboard kbd <text>` for typing, `t <x> <y>` for taps,
> `w <seconds>` to wait, and send an **empty** `interactionCommand` to capture a
> screenshot + UI hierarchy. The hierarchy's `hitPoint` is the tap target.

## 1. Prerequisites

- Docker Desktop running, testing stack up and seeded (from the backend repo):
  - `make start APP=hakuy ENV=testing`
  - `make seed APP=hakuy ENV=testing` ← **this** seeds the testing stack.
- A booted simulator: `xcrun simctl list devices booted`.
- The app built/installed on that simulator (see §5).

## 2. Sessions

The MCP tools are provided by the `xcode` MCP server (`xcrun mcpbridge`).

```
DeviceInteractionStartSession(deviceIdentifier: "<UDID or name>",
                              sessionIdentifier: "<unique Title Case name>")
  → returns interactionSessionKey            // copy this
DeviceInteractionSynthesize(interactSessionKey: "<key>",
                            interactionCommand: "<command>")
DeviceInteractionEndSession(interactionSessionKey: "<key>")
```

Gotchas (all observed):

- Use a **fresh, unique** `sessionIdentifier` each time. Reusing one returns
  `"This session identifier is currently in use or was recently used."`, and a
  stale key returns `{"data":"Session not found..."}` — just start a new session.
- The start response asks you to load the `device-interaction` skill and to use
  a subagent. The skill is not always resolvable; the literal commands in §3
  work without it. You may call `DeviceInteractionSynthesize` directly.
- Always `DeviceInteractionEndSession` when done (open sessions are expensive).

## 3. Commands (`interactionCommand`)

| Command | Meaning |
|---|---|
| `t <x> <y>` | Tap at screen points (use `hitPoint` from the hierarchy). |
| `sender keyboard kbd <text>` | Type `<text>`. The prefix `sender keyboard kbd` is literal; everything after it is taken **verbatim**, so it must be the **last** command. |
| `w <seconds>` | Wait. |
| *(empty string)* | Capture only: screenshot + hierarchy, no interaction. |

Notes:

- `type`, `tap`, `kbd` alone, etc. are rejected with
  `"Invalid command: '<x>'. To recover, review again all available commands in
  device-interaction skill"`.
- There is no swipe command documented here; prefer taps. To dismiss a modal
  bottom sheet, tap the dimmed area above it.
- A field must be tapped before `sender keyboard kbd` will type into it.
- Chain multiple actions in one string, e.g. `t 200 400 w 1 sender keyboard kbd tester123`.

## 4. Reading the response

Every `DeviceInteractionSynthesize` returns:

- `screenshotPath` — PNG at device resolution.
- `hierarchyPath` — element tree; authoritative for `hitPoint` targets. Grep it
  for `label:`, `Button`, `TextField`, `hitPoint`.
- `logsPath` — recent device logs.
- `applicationState` — may say `NotRun` even while the app is foregrounded;
  ignore it and trust the screenshot/hierarchy.

The hierarchy can be sparse during a screen transition. If a capture looks
mid-animation, send `w 2` then capture again.

## 5. Build & run the app on a simulator

```bash
# One specific booted simulator (UDID from `xcrun simctl list devices booted`):
make dev ENV=testing TARGET=<UDID>            # foreground; run it in the background and poll a log
```

`make dev` requires `ENV`; for simulator work use `ENV=testing`, which targets
the local Docker stack through the free Cloudflare tunnel. No dart-defines are
needed.

Run it detached so you can keep interacting:

```bash
nohup make dev ENV=testing TARGET=<UDID> > /tmp/dev.log 2>&1 &
# wait ~60-90s, then poll for the app to reach its first screen:
tail -20 /tmp/dev.log
```

Two `make dev` processes on the same project can fight over the build dir —
build/run one simulator at a time.

Seeded logins (password `tester123`): `tester@tester.com` (admin),
`tester2@tester.com` … `tester4@tester.com`.

## 6. Apple tooling for what the MCP doesn't cover

```bash
xcrun simctl location <UDID> set <lat>,<lng>        # simulate GPS
xcrun simctl io <UDID> screenshot /tmp/shot.png     # capture without a session
xcrun simctl launch <UDID> com.qallariy.hakuy       # relaunch (cold start)
xcrun simctl terminate <UDID> com.qallariy.hakuy    # force-quit before relaunch
```

## 7. Environment gotchas

- **No camera.** The simulator has no camera, so the AlleyCat staff scanner
  only ever reaches its `Camera unavailable` state. A camera-dependent step can
  be verified up to that screen, no further.
- **iOS 27 SDK.** The simulator runtime is iOS 27; the project's deployment
  target is 16.0 (`ios/Podfile` + `project.pbxproj`). Lower targets fail to
  build.
- **Onboarding is gated on the profile.** `public.profiles.onboarding_complete`
  decides the post-auth route. A stale session (token whose user/profile no
  longer exists) must land on **login**, never onboarding. To simulate a stale
  session: log in, then
  `delete from public.profiles where id = '<uid>';` and cold-launch — the
  expected result is `/login`.

## 8. Worked example: log in as tester2

```
StartSession("5D9094C2-22CC-4A6C-9BF6-5D2A908F723C", "Auth Verify A")
Synthesize(key, "")                         # capture login screen
Synthesize(key, "t 207 247")                # tap Email field (hitPoint)
Synthesize(key, "sender keyboard kbd tester2@tester.com")
Synthesize(key, "t 207 317")                # tap Password field
Synthesize(key, "sender keyboard kbd tester123")
Synthesize(key, "t 207 450")                # tap "Sign in"
Synthesize(key, "w 5")                      # wait for the map
Synthesize(key, "")                         # capture the map
EndSession(key)
```

Coordinates above were captured on an iPhone 17 Pro (402×874 pt). The iPhone 18
Pro has a different screen size, so treat them as illustrative only: always
re-read the hierarchy and use the reported `hitPoint`.
