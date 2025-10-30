import 'package:flutter/material.dart';
import 'core/theme/app_text.dart';
import 'core/theme/app_colors.dart';
import 'routes.dart';

void main() => runApp(const DeviceStoreApp());

class DeviceStoreApp extends StatelessWidget {
  const DeviceStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Device Store UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        textTheme: AppText.textTheme(context),
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black, primary: Colors.black),
        useMaterial3: true,
      ),
      routes: AppRoutes.map,
      initialRoute: AppRoutes.catalog,
    );
  }
}
