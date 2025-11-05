import 'package:flutter/material.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'home_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Finx Bank',
    theme: ThemeData.dark(),
    initialRoute: '/login',
    routes: {
      '/login': (_) => LoginPage(),
      '/signup': (_) => RegisterPage(),
      '/home': (_) => HomePage(),
    },
  );
}
