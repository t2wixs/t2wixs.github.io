import 'dart:js_interop';
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

void main() {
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

  Future<void> _sendNotification(BuildContext context, String loginType) async {
    const title = 'Вход выполнен!';
    final body = 'Вы успешно авторизовались через $loginType';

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

  void _goToNextScreen(BuildContext context, String loginType) {
    _sendNotification(context, loginType);

    Navigator.pushNamed(
      context,
      '/second',
      arguments: loginType,
    );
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
                onPressed: () => _goToNextScreen(context, "git"),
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
                onPressed: () => _goToNextScreen(context, "google"),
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
  late final Future<String> _loginFuture;

  @override
  void initState() {
    super.initState();
    _loginFuture = _fakeLoginProcess();
  }

  Future<String> _fakeLoginProcess() async {
    await Future.delayed(const Duration(seconds: 3));
    return 'Привет, Маша';
  }

  @override
  Widget build(BuildContext context) {
    final String loginType =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'git';

    final Widget imageWidget = loginType == "git"
        ? Image.network(
            'https://flaticon.com',
            width: 100,
            height: 100,
          )
        : Image.network(
            'https://flaticon.com',
            width: 100,
            height: 100,
          );

    return Scaffold(
      appBar: AppBar(title: const Text("Второй экран")),
      body: Center(
        child: FutureBuilder<String>(
          future: _loginFuture,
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
                const SizedBox(height: 40),
                imageWidget,
                const SizedBox(height: 20),
                Text(
                  'Вы вошли через: $loginType',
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
