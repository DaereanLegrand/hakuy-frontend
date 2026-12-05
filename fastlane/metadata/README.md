# Store listing metadata (draft)

Store listing copy for **Hakuy** (`com.qallariy.hakuy`), drafted per locale.

## Scope

The release lanes upload the **artifact only** (`skip_metadata` on iOS,
`skip_upload_metadata` on Android), so nothing here is pushed by fastlane.
These files are the source of truth for the copy entered by hand in App Store
Connect and the Google Play Console.

## Layout

```
metadata/
  en-US/                     # iOS (deliver)
    name.txt                 # <= 30 chars
    subtitle.txt             # <= 30 chars
    keywords.txt             # <= 100 chars, comma-separated
    description.txt          # <= 4000 chars
    promotional_text.txt     # <= 170 chars
    release_notes.txt
    support_url.txt
    marketing_url.txt
    privacy_url.txt
  es-419/                    # iOS (deliver)
  review_information/        # App Review contact + demo account (FILL BEFORE SUBMIT)
  android/
    en-US/                   # Play (supply)
      title.txt              # <= 30 chars
      short_description.txt  # <= 80 chars
      full_description.txt   # <= 4000 chars
      changelogs/<versionCode>.txt  # <= 500 chars, one per uploaded build
    es-419/
```

`changelogs/5.txt` matches `version: 1.1.1+5` in `pubspec.yaml`; add a new file
named after the build number on every upload.

Store graphics (icon, feature graphic, phone screenshots) are per-locale assets
under `android/<loc>/images/` and `../screenshots/<locale>/` (both tracked; the
repo-root `screenshots/` scratch dir stays gitignored). They are **not** present
yet and must be produced before a submission.

## Open items

- `review_information/*.txt` — owner fills the App Review contact and demo
  account.
- Store graphics: Play icon (512×512), feature graphic (1024×500), at least two
  phone screenshots; App Store 6.9" and 13" screenshots per locale.
- Legal pages already live at `https://hakuy.qallariy.lat/{privacy,support,terms}`.
