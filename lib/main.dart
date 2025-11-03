import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'login_page.dart';
import 'role_selection_page.dart';
import 'profile_page.dart';
import 'home_page.dart';
import 'add_task_page.dart';
import 'task_details_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),

        // '/role': (context) => const RoleSelectionPage(),
        '/profile': (context) =>
            const ProfilePage(role: ''), // Placeholder role
        '/home': (context) => const HomePage(
          role: '',
          name: 'Default Name',
          classOrSubject: 'Default Class',
        ),
        '/add-task': (context) => const AddTaskPage(),
        '/task-details': (context) => const TaskDetailsPage(role: ''),
      },
    );
  }
}
