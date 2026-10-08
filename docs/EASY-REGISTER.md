# easy-register (debug branch)

> Branch: `easy-register` (frontend). Companion: `Hakuy-backend` same branch.
> Debug-only; `main` keeps the normal email + password + OTP auth and onboarding.

## What the branch changes

- **Login is username-only.** `BuildConfig.easyRegister` (defaults true here,
  override with `--dart-define=EASY_REGISTER=false`) swaps the email/password form
  for a single **Username** field and an **"Entrar"** button. No password, no OTP,
  no "Sign up" toggle.
- **No onboarding.** `AuthNotifier.easyRegister()` synthesizes
  `<username>@hakuy.test` with password `tester123`, signs in (creating the
  account if needed), prefills the profile (`bike`/`auto`/`60`/`public`/
  `onboarding_complete`) and goes straight to the map. A pre-seeded username
  (e.g. `admin`) is handled by falling back to a password sign-in when Supabase
  answers `user_already_exists`.
- **Build default backend = testing.** With no `PROD=true` and no `URL=`,
  `DART_DEFINES` uses `API_TESTING_URL` from `.env`
  (`https://hakuy-api-testing.qallariy.lat`) for **every** target, including
  `android` and `ios-adhoc` (which exports the same URL to fastlane). `PROD=true`
  still uses the standard backend; `URL=<url>` overrides.

## AlleyCat point-to-point UI

Companion to the backend route-type migration:

- Event editor: **Route type** selector (Loop / Point-to-point), create/draft only.
- Checkpoint editor: **finish** switch for point-to-point events.
- Map: the finish station renders a flag (start + finish for point-to-point);
  middle stations keep A/B/C. Start/finish labels are `Inicio` / `Meta` for
  point-to-point and `Inicio / Meta` for loops.
- Finish actions (QR + non-QR) target the `is_finish` checkpoint.

## Verifying

```sh
make check                 # analyze + secrets
make dev TARGET=<sim-udid> # run against the testing API
```
Log in with `admin` (RBAC AlleyCat admin / scanner) or any other username as a
rider.

## Rebuild

The auth change ships in the app binary: rebuild any installed target to use the
seeded `admin` username (a brand-new username still worked before this change).

```sh
make build-install TARGET=android
make build TARGET=ios-adhoc
```
