import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/case_list_view.dart';
import 'views/login_view.dart';
import 'views/task_list_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Nyaya-Lite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/cases', page: () => CaseListView()), // Add this
        GetPage(name: '/tasks', page: () => TaskListView()),
      ],
    );
  }
}
