// web/firebase-messaging-sw.js
// Check SDK version: https://github.com/firebase/flutterfire/blob/master/packages/firebase_core/firebase_core_web/lib/src/firebase_sdk_version.dart
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-messaging-compat.js');

// Your Firebase config (from firebase_options.dart or console)
firebase.initializeApp({
  apiKey: "AIzaSyAjRxfU_OpZkb8qGXpvWkbdsQCCAd2BfPM",
  authDomain: "chat654098.firebaseapp.com",
  projectId: "chat654098",
    storageBucket: 'chat654098.appspot.com',
    messagingSenderId: '1029353265921',
    appId: '1:1029353265921:web:f7b0dd052d868201ba9900',
});

const messaging = firebase.messaging();

// Optional: handle background messages
messaging.onBackgroundMessage((payload) => {
  const title = payload.notification?.title || "Notification";
  const options = {
    body: payload.notification?.body || "You have a new message",
    icon: "/icons/Icon-192.png"
  };
  self.registration.showNotification(title, options);
});