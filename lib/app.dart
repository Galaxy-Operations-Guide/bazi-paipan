import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ui/pages/home/home_page.dart';
import 'core/theme/app_theme.dart';

class BaziPaipanApp extends StatelessWidget {
  const BaziPaipanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '八字排盘',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}
