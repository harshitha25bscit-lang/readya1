# READYA — Smart Disaster Preparedness & Readiness Assessment System

> **Ready. Set. Go.** A cross-platform disaster preparedness, readiness assessment, and safety action-planning application built with Flutter (Material 3) and a Vite/React web preview.

---

## Table of Contents
1. [Application Name](#1-application-name)
2. [Application ID](#2-application-id)
3. [Project Overview & Objectives](#project-overview--objectives)
4. [Application Features](#3-application-features)
5. [End Users](#4-end-users)
6. [Technical Flow](#5-technical-flow)
7. [Technologies & Stack](#technologies--stack)
8. [Installation & Execution Instructions](#installation--execution-instructions)
9. [Project Structure](#project-structure)
10. [Security & Offline Readiness](#security--offline-readiness)
11. [Testing, Analysis & APK Build](#testing-analysis--apk-build)
12. [Repository & Maintainer](#repository--maintainer)

## 1. Application Name

**READYA (Smart Disaster Preparedness & Readiness Assessment System)**

- **Display / Launcher Name:** `READYA`
- **Tagline:** *Ready. Set. Go.*
- **Brand Palette:** Primary Blue (`#1565C0`), Crisp White (`#FFFFFF` / `#F8FAFC`), Accent Orange (`#F97316`)

## 2. Application ID

The actual identifiers configured in this repository are:

| Configuration Field | Value | Source File |
| :--- | :--- | :--- |
| **Android `applicationId`** | `com.dogparksnear.app` | `Common-Template/Source-Code/android/app/build.gradle.kts` |
| **Android `namespace`** | `com.dogparksnear.app` | `Common-Template/Source-Code/android/app/build.gradle.kts` |
| **Android Launcher Label** | `READYA` | `Common-Template/Source-Code/android/app/src/main/AndroidManifest.xml` |
| **Flutter Package Name** | `dogparksnear` | `Common-Template/Source-Code/pubspec.yaml` |
| **App Version** | `1.0.0+1` | `Common-Template/Source-Code/pubspec.yaml` |
| **Web Preview Package** | `safora-safety-management` | `Common-Template/package.json` |

> **Note:** The Flutter Android Gradle configuration retains `com.dogparksnear.app` as the active `applicationId` and Kotlin package namespace (`MainActivity.kt`) to preserve compatibility with the existing template. The launcher label displayed to users is `READYA`.

## Project Overview & Objectives

READYA helps individuals, households, and organizations measure how prepared they are for common disasters and turn gaps into concrete, prioritized action items—even when internet connectivity is unavailable.

### Objectives
- **Structured Readiness Checks:** Replace guesswork with weighted, category-specific preparedness assessments.
- **Actionable Insights:** Automatically score readiness and surface missing safety actions sorted by priority.
- **Offline Resilience:** Keep critical emergency guides, checklists, and helplines accessible without a network.
- **Responsive Cross-Platform UX:** Provide an intuitive Blue, White, and Orange Material 3 experience on phones, tablets, and desktops.

## 3. Application Features

Below are the implemented features across the READYA application:

### Branding, Theme & Splash Screen
- **Professional Material 3 Theme** (`lib/theme/app_theme.dart`): Primary Blue (`#1565C0`), Crisp White (`#FFFFFF` / `#F8FAFC`), and Accent Orange (`#F97316`) with semantic typography, spacing, and radii tokens.
- **Splash Screen** (`lib/screens/splash_screen.dart`): Displays the READYA logo, tagline, and progress indicator, routing authenticated users to `AppShell` and signed-out users to `AuthScreen`.

### Responsive Layouts & Adaptive Navigation
- **Breakpoints** (`lib/theme/responsive.dart`): Mobile `< 600px`, Tablet `600px-1024px`, Desktop `>= 1024px` with `ResponsiveBuilder` and adaptive `gridColumns`.
- **Adaptive App Shell** (`lib/screens/app_shell.dart`): Switches automatically between a bottom `NavigationBar` on mobile and a collapsible/extended `NavigationRail` on tablet and desktop.

### Secure Authentication & Password Recovery
- **Auth Service** (`lib/services/auth_service.dart`): Supports user registration, login, logout, and password reset using random per-account salts and hashed passwords.
- **Auth Screen** (`lib/screens/auth_screen.dart`): Unified Login, Register, and Forgot Password form with password visibility toggle, shared `Validators`, and `AppFeedback` notifications.

### User Profile & Preferences
- **Profile Screen** (`lib/screens/profile_screen.dart`): Shows the signed-in user's name and email, an **Emergency Alerts** toggle, an **Offline Preparedness Mode** toggle wired to `OfflineCacheService`, app version info, and a **Sign Out** action.

### Disaster Category Selection
- **Category Model** (`lib/models/disaster_category.dart`): Defines 6 disaster types — **Flood**, **Earthquake**, **Fire**, **Cyclone**, **Medical**, and **Power Outage**.
- **Responsive Grid** (`lib/widgets/disaster_category_grid.dart`): Renders adaptive Blue/White/Orange selectable cards with clear icons and descriptions.

### Structured Preparedness Assessment
- **Assessment Bank** (`lib/models/preparedness_assessment.dart`): Weighted question banks tailored to each `DisasterType`.
- **Assessment Screen** (`lib/screens/assessment_screen.dart`): Interactive Yes/Not Yet question cards with live completion progress bar, instant save/update support, and direct links to the Action Plan and Safety Guide.

### Automatic Preparedness Score Calculation
- Computes a weighted percentage score on submission.
- Classifies results into three readiness tiers:
  - **High Readiness** (`>= 80%`)
  - **Moderate Readiness** (`50%-79%`)
  - **Needs Attention** (`< 50%`)

### Missing Safety Action Identification
- Every unanswered or `Not Yet` item is captured in `AssessmentResult.missingActions`.
- Highlighted immediately below the score card in an Accent Orange warning card.

### Personalized Prioritized Checklist
- **Checklist Screen** (`lib/screens/checklist_screen.dart`): Sorts missing safety actions by weight descending and labels each as **HIGH**, **MEDIUM**, or **STANDARD** priority with interactive completion checkboxes.

### Save, Edit, Delete & Assessment History
- **Storage Service** (`lib/services/assessment_storage_service.dart`): Full CRUD lifecycle (`save`, `update`, `delete`, `getAll`) for `SavedAssessment` entries.
- **History Screen** (`lib/screens/saved_assessments_screen.dart`): Lists saved assessments with **Edit** (prefills `AssessmentScreen`), **Action Plan**, and **Delete** (with confirmation dialog) actions.

### Emergency Preparedness Information
- **Info Screen** (`lib/screens/preparedness_info_screen.dart`): Structured **Before**, **During**, and **After** guidance per disaster category, plus an **Offline Quick-Reference Pack** card when offline mode is enabled.

### Disaster-Specific Safety Guidelines (DOs & DON'Ts)
- **Guidelines Screen** (`lib/screens/safety_guidelines_screen.dart`): Filterable chip bar for switching between disaster categories and viewing clear **DOs** and **DON'Ts** lists.

### Emergency Contact Information
- **Contacts Screen** (`lib/screens/emergency_contacts_screen.dart`): Displays official helplines (**112** National Emergency, **101** Fire & Rescue, **108** Ambulance, **1078** Disaster Helpline) and allows adding/deleting validated personal & family contacts.

### Notification & Alert System
- **Notification Service** (`lib/services/notification_service.dart`): Tracks in-app alerts with `info`, `warning`, and `critical` severity, unread count, mark-as-read, and dismissal.
- **Alerts Screen** (`lib/screens/notifications_screen.dart`): Color-coded alert feed with **Mark all read** support.

### Search & Filter Functionality
- **Reusable Widget** (`lib/widgets/search_filter_bar.dart`): Combines a search input with horizontal filter chips, wired into `SavedAssessmentsScreen` to filter by disaster name and readiness tier.

### Offline Access & Persistent Local Storage
- **Offline Cache Service** (`lib/services/offline_cache_service.dart`): Bundles quick-reference steps and essential items per disaster type.
- **Local Database Service** (`lib/services/local_database_service.dart`): JSON-backed persistent key-value store initialized in `main.dart` before `runApp`.

### Validation, UI Feedback & Secure Backend Sync
- **Validators & Error Handling** (`lib/utils/validators.dart`): Shared `requiredField`, `email`, `password`, `phone` validators plus `safeExecute` async wrapper.
- **Feedback Helpers** (`lib/widgets/feedback_helpers.dart`): `LoadingOverlay`, `AppFeedback.showSuccess`, and `AppFeedback.showError`.
- **Secure API Client & Sync** (`lib/services/api_client.dart`, `lib/services/sync_service.dart`): HTTPS-only `HttpClient` (15s timeout, Bearer token support) and offline-safe assessment/alert sync.

## 4. End Users

| User Group | How READYA Helps |
| :--- | :--- |
| **Households & Families** | Track 72-hour kits, complete home disaster checks, store family emergency contacts, and review Before/During/After steps. |
| **Students & Hostel Residents** | Access quick-reference safety guidelines, fire/earthquake checklists, and emergency numbers from mobile or desktop. |
| **Community Volunteers & Coordinators** | Use standardized weighted assessments to identify preparedness gaps across multiple households or locations. |
| **Small Offices & Shop Owners** | Audit fire exits, backup power, and first-aid readiness with saved history records for periodic reviews. |
| **Caregivers & Elderly Support** | Benefit from a high-contrast Blue/White/Orange UI, large touch targets, offline guides, and one-glance helplines. |

## 5. Technical Flow

### Architecture Layers
1. **Frontend (Mobile & Multi-Platform UI):** Flutter with Material 3 (`Common-Template/Source-Code/lib/`) adapts across Android, iOS, tablet, and desktop via `Responsive` and `AppShell`. A complementary React + Vite + TypeScript web workspace in `Common-Template/` powers the `localhost:8080` preview.
2. **Backend Integration Layer:** `SecureApiClient` enforces HTTPS-only JSON communication with 15-second timeouts and Bearer token auth. `SyncService` pushes saved assessments to `/assessments/sync` and retrieves alerts from `/alerts`, gracefully falling back when offline.
3. **Database & Offline Storage:** `LocalDatabaseService` persists app state to `readya_local_db.json` on device storage, while `OfflineCacheService` bundles static emergency packs and `AssessmentStorageService` manages active CRUD state.

### Application Workflow

```mermaid
flowchart TD
    A["Launch App (main.dart)"] --> B["Init LocalDatabaseService"]
    B --> C["SplashScreen (READYA Branding)"]
    C --> D{"AuthService.isLoggedIn?"}
    D -- No --> E["AuthScreen (Login / Register / Recover)"]
    E --> F["AppShell (Bottom Bar / NavigationRail)"]
    D -- Yes --> F
    F --> G["Select Disaster Category"]
    G --> H["AssessmentScreen (Weighted Questions)"]
    H --> I["Auto Score & Missing Actions"]
    I --> J["Save / Edit in AssessmentStorageService"]
    I --> K["ChecklistScreen (Prioritized Action Plan)"]
    I --> L["PreparednessInfoScreen (Offline Pack & Guides)"]
    J --> M["SavedAssessmentsScreen (Search & Filter)"]
    J --> N["SyncService -> SecureApiClient (HTTPS)"]
    N -. Offline Fallback .-> O["LocalDatabaseService (readya_local_db.json)"]
```

### Android Release APK Build Process
1. Ensure the **Flutter SDK** and **Android SDK / JDK 17** are installed (`flutter doctor`).
2. Navigate to `Common-Template/Source-Code`.
3. Fetch packages: `flutter pub get`
4. Run static checks: `flutter analyze`
5. Run tests: `flutter test`
6. Build release APK: `flutter build apk --release`
7. Copy artifact to project APK directory:
   ```powershell
   Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\readya-release.apk
   ```

> **Environment Note:** Flutter CLI is not pre-installed on this build machine, so the compiled `readya-release.apk` must be generated after installing Flutter SDK locally (or via CI/CD). Currently `android/app/build.gradle.kts` uses debug signing for `release` builds; configure a production keystore before publishing to the Play Store.

## Technologies & Stack

| Layer | Technology |
| :--- | :--- |
| Mobile Framework | Flutter (Dart SDK `^3.14.4`) |
| UI Design System | Material 3 (`material_ui: ^1.1.0`, `cupertino_icons: ^1.0.8`) |
| Android Build | Gradle Kotlin DSL (`build.gradle.kts`), Java/Kotlin JVM 17 |
| Web Preview | React 18, TypeScript, Vite 6, Tailwind CSS, Recharts, Lucide Icons |
| Persistence & Offline | `dart:io` JSON local DB + bundled offline preparedness packs |
| Networking | `dart:io` `HttpClient` wrapped with HTTPS-only `SecureApiClient` |

## Installation & Execution Instructions

### Clone the Repository
```bash
git clone https://github.com/harshitha25bscit-lang/readya1.git
cd readya1
```

### Run the Web Preview (`localhost:8080`)
Double-click `start-preview-8080.bat` in the repository root, or run:
```powershell
cd Common-Template
npm install
npm run build
npx vite preview --port 8080 --host
```

### Run the Flutter App
```powershell
cd Common-Template\Source-Code
flutter pub get
flutter run
```

## Project Structure
```text
readya1/
├── README.md                              # Project documentation (this file)
├── start-preview-8080.bat                 # Double-click localhost:8080 launcher
└── Common-Template/
    ├── package.json                       # React/Vite web preview workspace
    ├── apk/                               # Target folder for readya-release.apk
    └── Source-Code/                       # Flutter Android/iOS/Desktop project
        ├── pubspec.yaml
        ├── android/app/build.gradle.kts   # applicationId: com.dogparksnear.app
        └── lib/
            ├── main.dart                  # App entry & LocalDatabaseService init
            ├── models/                    # DisasterCategory, PreparednessAssessment
            ├── screens/                   # Splash, Auth, Shell, Assessment, Checklist,
            │                              # History, Guides, Contacts, Alerts, Profile
            ├── services/                  # Auth, Storage, Offline, LocalDB, API, Sync
            ├── theme/                     # AppTheme (Blue/White/Orange), Responsive
            ├── utils/                     # Validators & safeExecute
            └── widgets/                   # DisasterCategoryGrid, SearchFilterBar, Feedback
```

## Security & Offline Readiness
- **Password Hashing:** Per-account random salt via `Random.secure()` (no plaintext passwords stored).
- **Transport Security:** `SecureApiClient` rejects any non-`https://` endpoint.
- **Offline Guarantee:** Essential disaster packs, helplines, and local JSON storage function without network access.

## Testing, Analysis & Verification
```powershell
cd Common-Template\Source-Code
flutter analyze
flutter test
```

## Repository & Maintainer
- **Repository:** https://github.com/harshitha25bscit-lang/readya1.git
- **Default Branch:** `master`
- **Maintainer:** `harshitha25bscit-lang`
