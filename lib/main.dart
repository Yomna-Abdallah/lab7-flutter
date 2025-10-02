import 'package:day3/provider/product_provider.dart';
import 'package:day3/screens/home_screen.dart';
import 'package:day3/screens/splash_screen.dart';
import 'package:day3/screens/login_screen.dart';
// import 'package:day3/screens/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:day3/provider/user_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),

        initialRoute: "/",
        routes: {
          "/": (context) => SplashScreen(),
          "/home": (context) => HomeScreen(),
          // "/product": (context) => ProductScreen(),
          "/login": (context) => LoginScreen(),
        },
      ),
    );
  }
}
