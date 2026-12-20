![BringIt — Reminders that know where you are](docs/bringit/cover.png)

<p align="center">
  <a href="#app-tour">App tour</a> &nbsp; · &nbsp;
  <a href="#how-it-works">How it works</a> &nbsp; · &nbsp;
  <a href="#architecture">Architecture</a> &nbsp; · &nbsp;
  <a href="#onboarding-and-accounts">UI designs</a> &nbsp; · &nbsp;
  <a href="#run-locally">Setup</a> &nbsp; · &nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

# BringIt · Location-based reminders

> **“Remind me to pick up 1 kg of rasmalai when I’m near Jayanti Sweets.”**

A 6 pm alarm can catch you halfway across town. **BringIt** lets you pin an errand to a place and choose how close you want to be when your phone alerts you.

Built with **Flutter**, **Dart**, **Firebase** and **Google Maps** for Android and iOS.

## App tour

![Map picker, reminder editor and reminder list in BringIt](docs/bringit/reminders.png)

1. **[Pick a place](docs/bringit/screens/05-map.png)** on Google Maps and choose a radius in metres.
2. **[Create a reminder](docs/bringit/screens/06-new-reminder.png)** with a title and any details you’ll need when you arrive.
3. **[Manage your list](docs/bringit/screens/07-my-reminders.png)** to edit, pause, reactivate or delete reminders.

## How it works

A **geofence** is a virtual boundary around a place. For the sweet shop, a radius of 200 metres creates a circle centred on its map pin.

![A route enters the area around Jayanti Sweets and triggers a local reminder](docs/bringit/arrival.svg)

| Event | What BringIt does |
| --- | --- |
| You tap **Save** | Stores the task, coordinates, radius and active state in Cloud Firestore. |
| You activate a reminder | Registers the circular region with the device’s geofencing service. |
| The device detects entry | The geofence callback triggers a local notification with the task details. |
| The connection drops | Firestore keeps cached reminders available and syncs pending writes after reconnection. |

**Why the radius matters** — A larger radius can give you time to turn into the right street. A smaller radius brings the alert closer to the shop, but location accuracy and background delays matter more.

**Local alerts** — Once the phone registers a geofence, it can trigger the alert without waiting for a server to send a push message.

## Architecture

Flutter screens handle user input. The reminder model holds the task data, and separate Dart services handle authentication, storage, location and alerts.

| Service in `lib/src/services/` | Responsibility |
| --- | --- |
| `auth_service.dart` | Handles Firebase sign-in and identifies the current user. |
| `firestore_service.dart` | Creates, reads, updates and deletes reminder documents. |
| `location_service.dart` | Checks location access and handles permission requests. |
| `geofence_service.dart` | Registers regions and handles boundary events. |
| `notification_service.dart` | Displays local alerts and plays notification sounds. |

### Database Architecture

![Firestore Architecture](docs/bringit/firestore.png)

BringIt uses a hierarchical NoSQL data model with Cloud Firestore.

- User-specific reminder subcollections
- Firebase UID-based document organization
- Independent geofence configurations
- Offline persistence and synchronization

### Firestore data model

Each reminder is a document at `users/{uid}/todos/{todoId}`. The Firebase Authentication UID identifies the account, and the document ID identifies one reminder.

| Field | Type | Purpose |
| --- | --- | --- |
| `title`, `description` | String | Task name and details |
| `lat`, `lng` | Double | Centre of the geofence |
| `radius` | Number | Distance from the centre in metres |
| `active` | Boolean | Whether the reminder is enabled |
| `created_at` | Timestamp | When the reminder was created |

<details>
<summary><strong>Explore the project structure</strong></summary>

| Path | Contents |
| --- | --- |
| `lib/main.dart` | App entry point |
| `lib/src/models/todo.dart` | Reminder model |
| `lib/src/screens/home_screen.dart` | Dashboard and quick actions |
| `lib/src/screens/add_reminder.dart` | Reminder editor |
| `lib/src/screens/map_picker.dart` | Google Maps location picker |
| `lib/src/screens/reminder_list.dart` | Active and inactive reminders |
| `lib/src/widgets/` | Reusable UI components |

</details>

## Onboarding and accounts

![BringIt splash screen and illustrated introduction](docs/bringit/welcome.png)

The [splash screen](docs/bringit/screens/01-splash.png) and [welcome illustration](docs/bringit/screens/02-welcome.png) introduce the app before sign-in. The map uses the same black-and-white palette, with yellow highlighting the add button.

![Login, sign-up and profile designs](docs/bringit/account.png)

Users can [create an account](docs/bringit/screens/04-sign-up.png), [log in](docs/bringit/screens/03-log-in.png) with email and password, and [sign out](docs/bringit/screens/08-profile.png) from their profile.

**Google Sign-In** appears in the mockups and is planned for a future release.

[Browse all eight screen designs →](docs/bringit/screens/)

## Run locally

Install the Flutter SDK and set up Android Studio for Android or Xcode on macOS for iOS.

```bash
git clone https://github.com/Katariyajiya/bringit.git
cd bringit
flutter pub get
```

### Configure Firebase and Google Maps

1. Register your target platform in a [Firebase project](https://firebase.google.com/docs/flutter/setup).
2. Enable [Email/Password authentication](https://firebase.google.com/docs/auth/flutter/password-auth) and create a Cloud Firestore database.
3. Configure [Firestore rules](https://firebase.google.com/docs/firestore/security/rules-conditions) so users can access only their own reminder documents.
4. Add the Firebase configuration for your platform. Use `android/app/google-services.json` for Android or `ios/Runner/GoogleService-Info.plist` for iOS.
5. Enable the [Maps SDK](https://developers.google.com/maps/flutter-package/config) for your target platform and configure its API key.

Connect a device and launch the app.

```bash
flutter run
```

### Test an arrival alert

Grant location and notification permissions. Allow background location access to test with the app in the background.

1. Choose a nearby destination while you’re outside its boundary.
2. Set a 200 m radius and save an active reminder.
3. Put the app in the background and walk into the saved area.
4. Check that the notification displays the reminder you created.

**Timing** — Device settings, location accuracy and operating system limits affect alert delivery. [Android can delay background geofence events](https://developer.android.com/develop/sensors-and-location/location/geofencing) by several minutes.

---

<p align="center">
  Designed and developed by <a href="https://github.com/Katariyajiya"><strong>Jiya Katariya</strong></a>
</p>
