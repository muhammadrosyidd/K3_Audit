
Product Quality Audit - Full Flutter Web Dashboard (with Firebase)
=================================================================

This is a demo Flutter web project with:
- Firebase integration (Auth + Firestore) - firebase_options.dart included
- Login page (Firebase Email/Password)
- Sidebar + Topbar layout
- Dashboard page with chart & KPI cards
- Data Audit CRUD page (Firestore)
- Hazard (HIRA) page with colored risk table
- Generate PDF (saved to temp directory)

How to use:
1. Install Flutter and enable web platform.
2. Extract this project and open in VS Code or Android Studio.
3. Run `flutter pub get`
4. Run `flutter run -d chrome` to start the web app.
5. Use the login page to register/login (email/password) or use Firestore rules appropriately.

Note: firebase_options.dart is prefilled with the Firebase config you provided. If you prefer to use `flutterfire configure` later, replace that file.
# K3_Audit
