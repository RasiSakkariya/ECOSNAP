
import 'package:eco_snap/providers/donation_provider.dart';
import 'package:eco_snap/providers/historyprovider.dart';
import 'package:eco_snap/providers/payment_provider.dart';
import 'package:eco_snap/providers/profile_provider.dart';
import 'package:eco_snap/providers/task_provider.dart';

import 'package:eco_snap/providers/waste_provider.dart';
import 'package:eco_snap/providers/worker_history_provider.dart';
import 'package:eco_snap/screens/auth/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'providers/auth_provider.dart';


void main() {
  runApp(const EcoSnapApp());
}

class EcoSnapApp extends StatelessWidget {
  const EcoSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => WasteProvider()),
        ChangeNotifierProvider(create: (_) => DonationProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => PaymentProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
        ChangeNotifierProvider(create:  (_) => WorkerHistoryProvider()),
      ],
      child: MaterialApp(
        title: 'EcoSnap',
      
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen()
      ),
    );
  }
}
