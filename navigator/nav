import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  void _goToNextScreen(BuildContext context, String loginType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondScreen(loginType: loginType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar с кнопкой меню
      appBar: AppBar(backgroundColor: Colors.blue, title: const Text("t2wix")),

      // Drawer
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

      // Тело экрана с кнопками в строчку
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Кнопка 1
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
                // Передаем "git"
                onPressed: () => _goToNextScreen(context, "git"),
                child: const Text(
                  'Зайти с\nгит',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 20),
            // Кнопка 2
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
                // Передаем "google"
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

      // Нижнее меню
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

class SecondScreen extends StatelessWidget {
  final String loginType;
  const SecondScreen({super.key, required this.loginType});

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    if (loginType == "git") {
      imageWidget = Image.network(
        'https://cdn-icons-png.flaticon.com/512/25/25231.png',
        width: 100,
        height: 100,
      );
    } else {
      imageWidget = Image.network(
        'https://cdn-icons-png.flaticon.com/512/300/300221.png',
        width: 100,
        height: 100,
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Второй экран")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Привет, Маша',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            imageWidget,
            const SizedBox(height: 20),
            Text(
              'Вы вошли через: $loginType',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

