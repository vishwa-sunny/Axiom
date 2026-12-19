// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/app_shell.dart';
import 'state/commute_controller.dart';
import 'theme/commute_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  final controller = CommuteController();
  controller.initialize();
  runApp(CommuteIqApp(controller: controller));
}

class CommuteIqApp extends StatelessWidget {
  const CommuteIqApp({
    super.key,
    required this.controller,
  });

  final CommuteController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'COMMUTE IQ — Smarter Matches. Better Commutes.',
      debugShowCheckedModeBanner: false,
      theme: CommuteTheme.light(),
      home: AppShell(controller: controller),
    );
  }
}
