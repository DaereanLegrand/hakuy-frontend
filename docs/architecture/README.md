# Juega! — Architecture Overview

> **Last Updated:** 2026-08-09 (full codebase audit)

## System Overview

Juega! follows a **client-server architecture** with a thick client (Flutter) and a managed backend (Supabase). The frontend is organized into **feature slices** on top of a **core layer**. The backend is **PostgreSQL/PostGIS** with Supabase-managed auth, storage, and realtime.

> **Note:** Realtime (WebSocket) is configured client-side but **no feature subscribes to channels yet**; Edge Functions (Deno) are enabled but none are deployed. Both are future work.

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              CLIENT (Flutter)                               │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │   Feature    │  │   Feature    │  │   Feature    │  │   Feature    │   │
│  │    Auth      │  │   Tracking   │  │     Map      │  │   Profile    │   │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘   │
│         │                 │                 │                 │           │
│  ┌──────┴─────────────────┴─────────────────┴─────────────────┴───────┐   │
│  │                         CORE LAYER                                  │   │
│  │  Router (GoRouter)  │  Theme System  │  Constants  │  Logger       │   │
│  └──────┬─────────────────┬─────────────────┬─────────────────┬───────┘   │
│         │                 │                 │                 │           │
│  ┌──────┴─────────────────┴─────────────────┴─────────────────┴───────┐   │
│  │                      SHARED SERVICES / WIDGETS                      │   │
│  │         SupabaseConfig  │  MainShell  │  PremiumCard               │   │
│  └────────────────────────────────────┬────────────────────────────────┘   │
│                                       │                                    │
│                              State Management                             │
│                         (Flutter Riverpod / AsyncNotifier)                │
└───────────────────────────────────────┬────────────────────────────────────┘
                                         │ HTTPS / WebSocket
┌───────────────────────────────────────┴────────────────────────────────────┐
│                              BACKEND (Supabase)                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │
│  │  Auth/GoTrue │  │  PostgreSQL  │  │   Storage    │  │   Realtime   │   │
│  │   (JWT/PKCE) │  │  + PostGIS   │  │(Avatars/Ride Photos)│  │  (WebSocket) │   │
│  └──────────────┘  └──────────────┘  └──────────────┘  └──────────────┘   │
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                         EDGE RUNTIME (Deno v2)                      │   │
│  │              (Future: webhooks, aggregation, similarity)            │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘
```

## Layered Architecture

### 2.1 Presentation Layer (Screens / Widgets)
- **Responsibility:** Render UI, handle user input, animate transitions
- **Pattern:** `ConsumerWidget` / `ConsumerStatefulWidget` watching Riverpod providers

### 2.2 State Layer (Notifiers / Providers)
- **Responsibility:** Hold business logic, mutate state, orchestrate side effects (GPS, HTTP, Storage)
- **Pattern:** `AsyncNotifier<T>` + `AsyncNotifierProvider`

### 2.3 Domain Layer (Models / Constants)
- **Responsibility:** Immutable data structures, pure functions, configuration

### 2.4 Service Layer (External I/O)
- **Responsibility:** Abstract third-party SDKs (Supabase, Geolocator, Sensors, FilePicker)
