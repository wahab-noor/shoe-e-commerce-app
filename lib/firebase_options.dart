import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyB7G094jFIJwpxNLtqGPoRcp_WsTK_BLu0',
    appId: '1:847077248487:android:2a84da069487f480298142',
    messagingSenderId: '847077248487',
    projectId: 'e-commerce-75b9f',
    storageBucket: 'e-commerce-75b9f.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD45WZ-d5oKC_GOS4ZrxHM4sGhlt0D-NP4',
    appId: '1:847077248487:web:9124dd79934de6d8298142',
    messagingSenderId: '847077248487',
    projectId: 'e-commerce-75b9f',
    authDomain: 'e-commerce-75b9f.firebaseapp.com',
    storageBucket: 'e-commerce-75b9f.firebasestorage.app',
    measurementId: 'G-P5FBG2G7XL',
  );

}