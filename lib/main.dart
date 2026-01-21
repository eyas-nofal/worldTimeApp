import 'package:flutter/material.dart';
import 'package:worldtimeapp/pages/chooseCountryPage.dart';
import 'package:worldtimeapp/pages/loadingPage.dart';
import 'package:worldtimeapp/pages/startpage.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/LoadingPage',
      routes: {
        '/LoadingPage': (context) => const Loading(),
        '/StartPage': (context) => const StartPage(),
        '/ChooseCountryPage': (context) => const ChooseCountryPage(),
      },
    );
  }
}
