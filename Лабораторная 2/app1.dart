import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatefulWidget {
  const MyApp({super.key});
 
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Мой профиль',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: _isDark ? Brightness.dark : Brightness.light,
        ),
      ),
      home: ProfileScreen(
        isDark: _isDark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  
  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });
 
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
 
class _ProfileScreenState extends State<ProfileScreen> {
  int _likes = 0;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мой профиль'),
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AboutScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              widget.isDark ? Icons.brightness_7 : Icons.brightness_6,
            ),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Аватар
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue,
                child: Text(
                  'ПД',
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Имя
              const Text(
                'Павел Дёмин',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // Статус
              Text(
                'Bitrix-разработчик',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 24),
              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.email,
                          color: Colors.blue),
                      title: Text('Email'),
                      subtitle:
                          Text('d.pavel4@yandex.ru'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.phone,
                          color: Colors.green),
                      title: Text('Телефон'),
                      subtitle:
                          Text('+7 (913) 924-73-22'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.location_on,
                          color: Colors.red),
                      title: Text('Город'),
                      subtitle: Text('Новосибирск'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.school,
                          color: Colors.black),
                      title: Text('Университет'),
                      subtitle: Text('НГУЭУ'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // --- Заголовок секции ---
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Интересы',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // --- Теги ---
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: Icon(Icons.code,
                        size: 18),
                    label: Text('PHP'),
                  ),
                  Chip(
                    avatar: Icon(Icons.phone_android,
                        size: 18),
                    label: Text('TikTok'),
                  ),
                  Chip(
                    avatar: Icon(Icons.movie,
                        size: 18),
                    label: Text('Anime'),
                  ),
                  Chip(
                    avatar: Icon(Icons.sports_esports,
                        size: 18),
                    label: Text('CS 2'),
                  ),
                  Chip(
                    avatar: Icon(Icons.music_note,
                        size: 18),
                    label: Text('Electro Swing'),
                  ),
                ],
              ),
 
              const SizedBox(height: 24),
              // --- Кнопки ---
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _likes++;
                      });
                    },
                    icon: const Icon(Icons.favorite),
                    label: Text('Нравится ($_likes)'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Сообщение отправлено!'),
                          duration:
                              Duration(seconds: 2),
                        ),
                      );
                    },
                    icon: const Icon(Icons.message),
                    label:
                        const Text('Написать'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('О приложении'),
        backgroundColor:
            Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Profile App',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Версия 1.0.0',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Это учебное приложение, созданное '
              'в рамках лабораторной работы '
              'по Flutter.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text(
              'Использованные виджеты:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...['Scaffold & AppBar',
                'Column & Row',
                'Card & ListTile',
                'CircleAvatar',
                'Chip & Wrap',
                'ElevatedButton',
                'SnackBar',
                'Navigator',
            ].map((item) => Padding(
              padding:
                  const EdgeInsets.only(bottom: 4),
              child: Row(
                children: [
                  const Icon(Icons.check_circle,
                      size: 18, color: Colors.green),
                  const SizedBox(width: 8),
                  Text(item,
                      style: const TextStyle(
                          fontSize: 15)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
