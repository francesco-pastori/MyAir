import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "your_api_key",
            authDomain: "your-firebase-project.firebaseapp.com",
            projectId: "your-firebase-project",
            storageBucket: "your-firebase-project.appspot.com",
            messagingSenderId: "YOUR_SENDER_ID",
            appId: "YOUR_APP_ID"));
  } else {
    await Firebase.initializeApp();
  }
}
