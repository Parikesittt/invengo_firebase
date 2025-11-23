import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:invengo/features/auth/presentation/provider/auth_provider.dart';
import 'package:invengo/features/auth/presentation/provider/profile_provider.dart';
import 'package:invengo/firebase_options.dart';
import 'package:invengo/route.dart';
import 'package:invengo/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider.create()),
        ChangeNotifierProvider(create: (_) => ProfileProvider.create()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp.router(
      title: 'InvenGo',
      theme: themeProvider.themeData,
      debugShowCheckedModeBanner: false,
      routerConfig: _appRouter.config(),
    );
  }
}
