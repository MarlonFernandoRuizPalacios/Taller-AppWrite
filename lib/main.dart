import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:appwrite/appwrite.dart';

import 'core/config/app_config.dart';
import 'presentation/pages/home_page.dart';
import 'controllers/user_controller.dart';
import 'data/repositories/user_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final client = AppwriteConfig.initClient();
  final databases = Databases(client);

  // Inyección con GetX
  Get.put<TaskRepository>(TaskRepository(databases));
  Get.put<TaskController>(
    TaskController(repository: Get.find<TaskRepository>()),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Appwrite Mascotas',
      theme: ThemeData(primarySwatch: Colors.deepOrange, useMaterial3: false),
      home: HomePage(),
    );
  }
}
