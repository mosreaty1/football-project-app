import 'package:flutter/material.dart';

import 'screens/root_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const StriqApp());
}

class StriqApp extends StatelessWidget {
  const StriqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STRIQ',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const RootShell(),
    );
  }
}
