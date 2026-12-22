import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyC04Hl6LBRlEBSAxvY2pRttXY9q_8D3jN4",
            authDomain: "find-a-spot-fyfy1p.firebaseapp.com",
            projectId: "find-a-spot-fyfy1p",
            storageBucket: "find-a-spot-fyfy1p.firebasestorage.app",
            messagingSenderId: "491385315194",
            appId: "1:491385315194:web:39c06cf8bd359ae6a380c3",
            measurementId: "G-1KBSL7412P"));
  } else {
    await Firebase.initializeApp();
  }
}
