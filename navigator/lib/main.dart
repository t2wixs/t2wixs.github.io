import 'dart:js_interop';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyC0PYDeNP9mfL8DB_AYvTOSZjVJzRCkPEs",
      authDomain: "rpm-s-1d227.firebaseapp.com",
      databaseURL: "https://rpm-s-1d227-default-rtdb.firebaseio.com",
      projectId: "rpm-s-1d227",
      storageBucket: "rpm-s-1d227.firebasestorage.app",
      messagingSenderId: "917641301693",
      appId: "1:917641301693:web:3bca7232c629eebe2331d4"
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
      },
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  Future<void> _sendNotification(BuildContext context, String userName) async {
    const title = 'Вход выполнен!';
    final body = 'Добро пожаловать, $userName';

    try {
      final permission = await web.Notification.requestPermission().toDart;
      if (permission.toDart == 'granted') {
        web.Notification(title, web.NotificationOptions(body: body));
        return;
      }
    } catch (_) {}

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title $body')),
      );
    }
  }

  Future<void> _signInAndGo(BuildContext context, String loginType) async {
    try {
      UserCredential userCredential;

      if (loginType == "git") {
        final githubProvider = GithubAuthProvider();
        userCredential =
            await FirebaseAuth.instance.signInWithPopup(githubProvider);
      } else {
        final googleProvider = GoogleAuthProvider();
        userCredential =
            await FirebaseAuth.instance.signInWithPopup(googleProvider);
      }

      final user = userCredential.user;
      final userName = user?.displayName ?? user?.email ?? 'Пользователь';

      if (context.mounted) {
        await _sendNotification(context, userName);
      }

      if (context.mounted) {
        Navigator.pushNamed(
          context,
          '/second',
          arguments: loginType,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка входа: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue, title: const Text("t2wix")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Меню',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Главная'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Настройки'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 140,
              height: 60,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.black, width: 2),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                onPressed: () => _signInAndGo(context, "git"),
                child: const Text(
                  'Зайти с\nгит',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 20),
            SizedBox(
              width: 140,
              height: 60,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.black, width: 2),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                onPressed: () => _signInAndGo(context, "google"),
                child: const Text(
                  'зайти через\nгугл',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.purple,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: 80,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
            ),
            Container(
              width: 80,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
            ),
            Container(
              width: 80,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  late final Future<String> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = _loadRealProfile();
  }

  Future<String> _loadRealProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    await user?.reload();
    final updatedUser = FirebaseAuth.instance.currentUser;
    final name = updatedUser?.displayName ?? updatedUser?.email ?? 'Гость';
    return 'Привет, $name!';
  }

  @override
  Widget build(BuildContext context) {
    final String loginType =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'git';
    final user = FirebaseAuth.instance.currentUser;

    final String fallbackIcon = loginType == "git"
        ? 'https://flaticon.com'
        : 'https://flaticon.com';

    return Scaffold(
      appBar: AppBar(
        title: const Text("Второй экран"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: Center(
        child: FutureBuilder<String>(
          future: _profileFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Загрузка профиля...'),
                ],
              );
            }

            if (snapshot.hasError) {
              return Text('Ошибка: ${snapshot.error}');
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  snapshot.data ?? '',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                ClipOval(
                  child: Image.network(
                    user?.photoURL ?? fallbackIcon,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Вы вошли через: $loginType (${user?.email ?? ''})',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
