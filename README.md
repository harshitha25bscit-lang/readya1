# READYA

Emergency Preparedness & Readiness Mobile Application.

## Vision
Ready. Set. Go. Empowering households with structured disaster readiness.

## Supported Platforms
- Android
- iOS
- Tablet
- Desktop

## UI & Theme
- Primary Blue: `#1565C0`
- Crisp White: `#FFFFFF`
- Accent Orange: `#F97316`

## Responsive Breakpoints
- Mobile: `< 600px`
- Tablet: `600px - 1024px`
- Desktop: `>= 1024px`

### Navigation Shell
Uses `NavigationBar` on mobile and `NavigationRail` on tablet/desktop.

## Splash Screen
Displays the READYA logo, tagline, and routes based on auth state.

## Authentication
- Secure registration
- Email/password login
- Password recovery
- Sign out

### Password Policy
Minimum 8 characters, at least 1 uppercase letter, and 1 number.

## User Profile
Displays signed-in user details, alert preferences, and Sign Out.

## Disaster Categories
Supports Flood, Earthquake, Fire, Cyclone, Medical, and Power Outage.

## Preparedness Assessment
Weighted question bank tailored to each disaster category.

### Readiness Scoring
Calculates percentage score and classifies High, Moderate, or Needs Attention.

### Missing Safety Actions
Automatically highlights unchecked items after assessment submission.

## Prioritized Checklist
Sorts missing actions into High, Medium, and Standard priority.

## Assessment History
Allows viewing, editing, and deleting saved assessments.

## Preparedness Guides
Structured Before, During, and After safety steps per disaster.

## Safety Guidelines
Interactive DOs and DON'Ts filterable by disaster category.

## Emergency Contacts
Includes official helplines (112, 101, 108, 1078) and personal contacts.

## Notification System
In-app safety alerts with severity levels and mark-as-read support.

## Search & Filter
Reusable search input and filter chips for history and guidelines.

## Offline Access
Bundled quick-reference steps and essential items available offline.

## Local Storage
JSON-backed `LocalDatabaseService` for persistent offline data.

## Input Validation
Shared validators for required fields, emails, passwords, and phone numbers.

### Error Handling
Uses `safeExecute` to catch async errors gracefully.

## UI Feedback
Includes `LoadingOverlay` and `AppFeedback` success/error snackbars.

## Secure API Client
Enforces HTTPS-only requests, 15s timeout, and Bearer token headers.

## Sync Service
Syncs local assessments and fetches alerts with offline fallback.

## Local Preview (localhost:8080)
Double-click `start-preview-8080.bat` to launch the web preview.

## Android APK Build
Run `flutter build apk --release` inside `Common-Template/Source-Code`.

### APK Output
Copy `app-release.apk` to `Common-Template/apk/readya-release.apk`.

## Prerequisites
- Flutter SDK (for Android/iOS builds)
- Node.js (for web preview)

## Project Structure
- `Common-Template/Source-Code/lib/models/`: Data models
- `Common-Template/Source-Code/lib/screens/`: UI screens

- `Common-Template/Source-Code/lib/services/`: Auth, storage, sync, API

- `Common-Template/Source-Code/lib/theme/`: Colors & responsive helpers
- `Common-Template/Source-Code/lib/widgets/`: Reusable UI

- `Common-Template/Source-Code/lib/utils/`: Validators and helpers

## Code Quality
Modular single-purpose files with Dartdoc comments on core services.

## State Management
Lightweight `StatefulWidget` and singleton service architecture.

## Security
Salted password hashing and strict HTTPS enforcement.

## Accessibility
High-contrast Blue/White/Orange palette and clear typography.

## Testing
Run `flutter test` inside `Common-Template/Source-Code`.

## Static Analysis
Run `flutter analyze` to verify zero lints or warnings.

## Contributing
1. Fork the repo
2. Create a feature branch
3. Commit & open a PR

## Repository
https://github.com/harshitha25bscit-lang/readya1.git

## License
Maintained by harshitha25bscit-lang.
