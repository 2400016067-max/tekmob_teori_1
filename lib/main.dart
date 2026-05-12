import 'package:flutter/material.dart';
// Import screens yang telah kamu buat
import 'screens/home_screen.dart';
import 'screens/add_task_screen.dart';
import 'screens/detail_task_screen.dart';

void main() {
  runApp(const TaskReminderApp());
}

class TaskReminderApp extends StatelessWidget {
  const TaskReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Reminder',
      debugShowCheckedModeBanner: false,
      // Menggunakan tema agar aplikasi terlihat profesional
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Definisi Routing: Ini lebih rapi daripada Navigator.push biasa
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/add-task': (context) => const AddTaskScreen(),
        // Detail task biasanya membutuhkan parameter, 
        // tapi untuk routing dasar kita siapkan jalurnya dulu.
        '/detail-task': (context) => const DetailTaskScreen(),
      },
    );
  }
}