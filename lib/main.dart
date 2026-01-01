import 'package:flutter/material.dart';
import 'package:samportal/tema.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

import 'onboarding.dart';
import 'home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isFirst = prefs.getBool('first_open') ?? true;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
      ],
      child: MyApp(isFirst: isFirst),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirst;

  const MyApp({super.key, required this.isFirst});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeController>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Samportal',
      theme: ThemeData(
        brightness: theme.isDark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor:
            theme.isDark ? Colors.black : const Color.fromARGB(255, 255, 101, 5),
      ),
      home: isFirst ? const OnboardingPage() : const HomePage(),
    );
  }
}
