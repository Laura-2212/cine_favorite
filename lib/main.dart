import 'package:flutter/material.dart';

import 'services/user_service.dart';
import 'views/login_page.dart';
import 'views/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final loggedIn =
      await UserService.isLoggedIn();

  runApp(
    CineFavorite(
      loggedIn: loggedIn,
    ),
  );
}

class CineFavorite extends StatelessWidget {
  final bool loggedIn;

  const CineFavorite({
    super.key,
    required this.loggedIn,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'CineFavorite',

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
      ),

      home: loggedIn
          ? const HomePage()
          : const LoginPage(),
    );
  }
}