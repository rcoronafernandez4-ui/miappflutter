import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'providers/user_provider.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: const LevelUpXApp(),
    ),
  );
}

class LevelUpXApp extends StatelessWidget {
  const LevelUpXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LEVELUPX',
      debugShowCheckedModeBanner: false,
     theme: ThemeData(
  fontFamily: 'Poppins',
  useMaterial3: true,
),
      home: const LoginScreen(),
    );
  }
}