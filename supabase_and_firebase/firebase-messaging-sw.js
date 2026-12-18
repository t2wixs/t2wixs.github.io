const base = 'https://www.gstatic.com' + '/firebasejs/10.14.1/';
importScripts(base + 'firebase-app-compat.js');
importScripts(base + 'firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: "AIzaSyC0PYDeNP9mfL8DB_AYvTOSZjVJzRCkPEs",
  authDomain: "rpm-s-1d227.firebaseapp.com",
  projectId: "rpm-s-1d227",
  storageBucket: "rpm-s-1d227.firebasestorage.app",
  messagingSenderId: "917641301693",
  appId: "1:917641301693:web:3bca7232c629eebe2331d4"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  const title = payload.notification?.title || "Новое уведомление";
  const options = {
    body: payload.notification?.body || ""
  };
  self.registration.showNotification(title, options);
});
