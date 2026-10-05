# Hakuy v1.0.2

Gamified fitness tracker for cyclists & runners worldwide.

Record GPS rides, collect prismas on the map, compete on monthly leaderboards, and share activities in the feed.

**TestFlight notes:** Use email+password signup (OTP code sent to your email). GPS required for tracking. Background location required to keep tracking alive. Report bugs via the debug log at Settings → Depuración. Not TestFlight approved yet — installed via direct IPA or ad-hoc distribution.

Built with Flutter + Supabase (PostGIS).

---

## Architecture

Structural pieces of the Flutter app. Supabase is the only backend; fitness
data comes from device GPS + barometer (no HealthKit/Google Fit), with a native
iOS location bridge and an Android foreground service plus anti-cheat integrity
checks.

```mermaid
flowchart TB
    subgraph Presentation["Presentation"]
        UI["features/*/screens<br/>auth, map, tracking, profile,<br/>social, leaderboard, settings, alleycat"]
        WID["shared/widgets"]
        THEME["core/theme + design_tokens"]
    end
    subgraph Bootstrap["Bootstrap and DI"]
        MAIN["main.dart<br/>Supabase.init, background service,<br/>logging, error handlers"]
        APP["HakuyApp MaterialApp.router<br/>18 locales"]
        DI["ProviderScope Riverpod 3"]
    end
    subgraph Routing["Routing"]
        ROUTER["GoRouter routerProvider"]
        GATES["auth redirect + RBAC<br/>admin / alleycat staff"]
        SHELL["ShellRoute MainShell 5 tabs"]
    end
    subgraph State["State management"]
        PROV["AsyncNotifier providers<br/>router, auth, theme, tracking, profile,<br/>map, social, leaderboard, privacy zones"]
    end
    subgraph Services["Services and I/O"]
        SUPA["SupabaseConfig<br/>client singleton"]
        GEO["geolocator + sensors_plus<br/>+ permission_handler"]
        IOSLOC["ios_location_service<br/>MethodChannel com.qallariy.hakuy/location"]
        INTEG["LocationIntegrityService<br/>com.qallariy.hakuy/integrity"]
        TRACK["TrackingEngine<br/>+ FlutterBackgroundService"]
        MAP["flutter_map + RetryVectorTileProvider"]
        STORE["shared_preferences +<br/>flutter_secure_storage + TrackingSecureStore"]
        ANTI["clock_sync, time_obfuscation,<br/>reverse_geocode MVT"]
    end
    subgraph Native["Native platform"]
        IOSN["iOS AppDelegate / SceneDelegate<br/>CLLocationManager bestForNavigation"]
        ANDN["Android foreground service<br/>location + fake-GPS detection"]
    end
    subgraph External["External"]
        SUPAE["Supabase<br/>Auth / PostgREST / Storage"]
        TILES["tiles.qallariy.lat MVT"]
        SMTP["SMTP OTP server side"]
    end
    MAIN --> APP
    APP --> ROUTER
    ROUTER --> GATES
    GATES --> SHELL
    UI --> PROV
    WID --> UI
    THEME --> UI
    PROV --> SUPA
    PROV --> GEO
    PROV --> TRACK
    UI --> MAP
    MAP --> TILES
    GEO --> IOSLOC
    IOSLOC --> IOSN
    GEO --> ANDN
    INTEG --> ANDN
    TRACK --> STORE
    PROV --> STORE
    SUPA --> SUPAE
    SUPA --> SMTP
    PROV --> ANTI
    ANTI --> MAP
```

## Deployment

`make init` selects the backend; `make dev` runs the app against the local
`533xx` Supabase stack, a tunnel, or production. Physical Android from macOS
goes through adb-over-SSH tunnels; `fastlane` and GitHub Actions handle iOS/Play
distribution.

```mermaid
flowchart LR
    subgraph Dev["Developer Mac"]
        SRC["Hakuy/frontend<br/>Flutter"]
        MK["Makefile<br/>init / dev / build"]
        FL["fastlane"]
        TUN["adb tunnels<br/>pick_tunnel_host.sh"]
    end
    subgraph Targets["App targets"]
        IOS["iOS 16+<br/>com.qallariy.hakuy"]
        AND["Android<br/>com.qallariy.hakuy"]
    end
    subgraph LocalBE["Local backends"]
        DOCKER["Local Supabase<br/>Kong :53386<br/>Postgres :53382"]
        TESTAPI["hakuy-api-testing.qallariy.lat"]
    end
    subgraph ProdBE["Production"]
        PRODAPI["hakuy-api.qallariy.lat"]
        VM205["HakuyBackend VM<br/>192.168.64.205"]
    end
    subgraph Ext["External services"]
        TILES["tiles.qallariy.lat"]
        PRIV["hakuy.qallariy.lat<br/>privacy / EULA"]
        ASC["App Store Connect"]
        PLAY["Google Play"]
    end
    subgraph CIC["CI"]
        GHA["GitHub Actions<br/>build-ios / adhoc"]
        GITEA["Gitea Actions<br/>analyze + static gates"]
    end
    SRC --> MK
    MK --> IOS
    MK --> AND
    TUN --> AND
    SRC --> FL
    FL --> ASC
    FL --> PLAY
    IOS -.-> DOCKER
    AND -.-> DOCKER
    DOCKER --> TESTAPI
    IOS -->|prod| PRODAPI
    AND -->|prod| PRODAPI
    PRODAPI --> VM205
    IOS --> TILES
    IOS --> PRIV
    SRC --> GHA
    SRC --> GITEA
```
