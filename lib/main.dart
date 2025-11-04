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
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile'),
          actions: [
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
            ),
          ],
        ),
        body: const ProfilePage(),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Profile Header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://avatars.githubusercontent.com/u/default',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Phuc Le',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const Text(
                    'Flutter Developer',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Personal Information
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.email),
                  title: Text('Email'),
                  subtitle: Text('phucld.22git@vku.udn.vn'),
                ),
                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Phone'),
                  subtitle: Text('+1 234 567 890'),
                ),
                ListTile(
                  leading: Icon(Icons.location_on),
                  title: Text('Location'),
                  subtitle: Text('Da Nang, VN'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Skills
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Skills',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(label: Text('Flutter')),
                      Chip(label: Text('Dart')),
                      Chip(label: Text('Firebase')),
                      Chip(label: Text('Git')),
                      Chip(label: Text('UI/UX')),
                      Chip(label: Text('REST API')),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Social Links
          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.link),
                  title: Text('GitHub'),
                  subtitle: Text('@phucledio'),
                  trailing: Icon(Icons.open_in_new),
                ),
                ListTile(
                  leading: Icon(Icons.link),
                  title: Text('LinkedIn'),
                  subtitle: Text('phucle'),
                  trailing: Icon(Icons.open_in_new),
                ),
                ListTile(
                  leading: Icon(Icons.link),
                  title: Text('Twitter'),
                  subtitle: Text('@phucle'),
                  trailing: Icon(Icons.open_in_new),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
