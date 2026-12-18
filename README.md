# StudyPilot - T2: Onboarding, Authentication and Role-Based Flows

**Internship:** Megsyra Solutions - App Development (26T-M2-AD)
**Task:** T2 - Build onboarding, authentication and role-based user flows
**Output:** Complete user access flow
**Project:** P03 - AI-Powered Student Productivity App

## Overview

T2 adds the full user access flow to StudyPilot (built in T1): a 3-page onboarding, login, account creation with a role choice, role-based navigation and logout.

## User flow

```
Onboarding (first launch) -> Login -> Main app (depends on role)
                              |
                         Create account (choose Student or Mentor)
```

## Role-based access

| Role | Tabs |
|------|------|
| Student | Home, Tasks, Progress, Assistant, Profile |
| Mentor | Dashboard (student progress), Tasks, Profile |

## Features

- 3-page onboarding with page indicator, Skip and Get started
- Login and registration forms with validation (email format, password length, matching passwords)
- Friendly error messages (wrong password, email already registered)
- Role selection at sign-up (Student or Mentor)
- Role-based bottom navigation and screens
- Profile screen with the user's role, access list and confirmed logout
- Auth gate that shows onboarding, login or the app depending on state

## Authentication note

Authentication is **local and in-memory** (no backend), so accounts reset when the app restarts. All screens talk to `AuthService`, so a real provider such as Firebase Auth can replace it later without changing the UI.

**Demo accounts** (password `123456`):

- student@demo.com
- mentor@demo.com

## Project structure

```
lib/
  main.dart
  app/            # app, theme, routes, auth_gate, main_shell
  core/
    models/       # AppUser, UserRole, TaskItem, StudentSummary
    services/     # AuthService
    utils/        # Validators
    widgets/      # Reusable components (incl. AppTextField)
  features/
    onboarding/ auth/ home/ tasks/ progress/ assistant/ profile/ mentor/
```

## How to run

```bash
flutter pub get
flutter run
```

## Screenshots

Add your screenshots to a `screenshots/` folder (onboarding, login, register, student home, mentor dashboard, profile).

## What comes next

- T3: state management, forms and validation
- T4: REST API integration
- T5: offline storage, notifications and background sync
- T6: AI feature, testing and release build

## Author

Add your name and college here.

## AI assistance

This project was built with AI assistance (Claude by Anthropic), as permitted by the internship guidelines. I ran, tested and customised the code myself.
