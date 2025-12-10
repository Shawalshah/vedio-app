import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase configuration options for different platforms
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return web;
      case TargetPlatform.linux:
        return web;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBsQq-iN8BnmH1h09-8ZEMhsBlile8-dKg',
    appId: '1:1051877725930:android:615485cb28aa550f7b2993',
    messagingSenderId: '1051877725930',
    projectId: 'video-app-f9000',
    storageBucket: 'video-app-f9000.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBsQq-iN8BnmH1h09-8ZEMhsBlile8-dKg',
    appId: '1:1051877725930:android:615485cb28aa550f7b2993',
    messagingSenderId: '1051877725930',
    projectId: 'video-app-f9000',
    storageBucket: 'video-app-f9000.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBsQq-iN8BnmH1h09-8ZEMhsBlile8-dKg',
    appId: '1:1051877725930:android:615485cb28aa550f7b2993',
    messagingSenderId: '1051877725930',
    projectId: 'video-app-f9000',
    storageBucket: 'video-app-f9000.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBsQq-iN8BnmH1h09-8ZEMhsBlile8-dKg',
    appId: '1:1051877725930:android:615485cb28aa550f7b2993',
    messagingSenderId: '1051877725930',
    projectId: 'video-app-f9000',
    storageBucket: 'video-app-f9000.firebasestorage.app',
  );
}
