import 'package:flutter/material.dart';

import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/onboarding/data/pin_service.dart';
import 'package:app/features/onboarding/screens/pin_entry_screen.dart';

class IryaApp extends StatelessWidget {
  const IryaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IRYA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: PinEntryScreen(
        pinService: PinService(),
      ),
    );
  }
}