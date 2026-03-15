import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'dart:io' show Platform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    if (Platform.isIOS) {
      return ios;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCSiZ2t1vVj3SgnAJiquyI4L7P7Jcvj-ew',
    appId: '1:746255923146:android:ba5163d8c74c7e96be8133',
    messagingSenderId: '746255923146',
    projectId: 'spiritual-insights-app',
    storageBucket: 'spiritual-insights-app.firebasestorage.app',
    databaseURL: 'https://spiritual-insights-app.firebaseio.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD_INSERT_YOUR_IOS_API_KEY',
    appId: '1:746255923146:ios:INSERT_YOUR_APP_ID',
    messagingSenderId: '746255923146',
    projectId: 'spiritual-insights-app',
    storageBucket: 'spiritual-insights-app.appspot.com',
    databaseURL: 'https://spiritual-insights-app.firebaseio.com',
  );
}
