![BringIt Banner](docs/bringit/cover.png)

<h1 align="center">BringIt</h1>

<p align="center">
  Location-Based Reminder Application
</p>

<p align="center">
  Flutter • Dart • Firebase • Google Maps • Geofencing
</p>

---

## Overview

BringIt is a cross-platform mobile application that delivers location-triggered reminders using geofencing and local notifications.

Associate a task with a geographic location, define a radius, and receive an alert when you enter the designated area.

> “Remind me to pick up rasmalai when I reach Jayanti Sweets.”

## App Design

![Reminder Flow](docs/bringit/reminders.png)

## Key Features

- **Geofencing** — Trigger reminders on geographic boundary entry.
- **Custom Radius** — Configure proximity thresholds in metres.
- **Map Integration** — Select locations using Google Maps.
- **Background Monitoring** — Monitor geofence events subject to OS restrictions.
- **Local Notifications** — Deliver on-device alerts with sound.
- **Reminder Management** — Create, edit, activate and delete reminders.
- **Authentication** — Email and password authentication using Firebase.
- **Offline Persistence** — Cache reminder data using Cloud Firestore.

## How It Works

![Geofencing Animation](docs/bringit/arrival.svg)

1. Create a reminder.
2. Select a geographic location.
3. Configure the trigger radius.
4. Store reminder metadata in Cloud Firestore.
5. Register the geofence on the device.
6. Trigger a local notification on geofence entry.

## UI & UX

### Onboarding

![Onboarding](docs/bringit/welcome.png)

### Authentication & Profile

![Authentication](docs/bringit/account.png)

[Explore all eight screens →](docs/bringit/screens/)

## Technology Stack

| Component | Technology |
|-----------|------------|
| Framework | Flutter |
| Language | Dart |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Maps | Google Maps SDK |
| Location Services | Geolocation & Geofencing |
| Notifications | Local Notifications |

## Project Architecture

The application follows a service-based architecture with separation of UI, data models and business logic.

```text
lib/
├── main.dart
└── src/
    ├── models/
    ├── services/
    │   ├── auth_service.dart
    │   ├── firestore_service.dart
    │   ├── geofence_service.dart
    │   ├── location_service.dart
    │   └── notification_service.dart
    ├── screens/
    └── widgets/
```

## Database Design

Cloud Firestore stores reminders in user-specific subcollections.

```text
users/{uid}/todos/{todoId}
```

| Field | Data Type |
|-------|-----------|
| title | String |
| description | String |
| lat | Double |
| lng | Double |
| radius | Number |
| active | Boolean |
| created_at | Timestamp |

## Permissions

- Foreground location access
- Background location access
- Notification permission

## Getting Started

### Prerequisites

- Flutter SDK
- Android Studio or Xcode
- Firebase project
- Google Maps API key

### Installation

```bash
git clone https://github.com/Katariyajiya/bringit.git
cd bringit
flutter pub get
```

### Configuration

- Enable Cloud Firestore and Firebase Authentication.
- Enable Email/Password authentication.
- Configure Google Maps SDK credentials.
- Add `google-services.json` for Android.
- Add `GoogleService-Info.plist` for iOS.

### Run

```bash
flutter run
```

---

<p align="center">
  Designed & Developed by
  <a href="https://github.com/Katariyajiya">
    <b>Jiya Katariya</b>
  </a>
</p>
