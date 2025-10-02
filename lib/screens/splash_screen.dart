import 'package:day3/screens/home_screen.dart';
import 'package:day3/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

    _navigateToLogin() async{
      final SharedPreferences prefs =await SharedPreferences.getInstance();
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;
      bool? islogin =prefs.getBool('isLogin');
      if(islogin != null && islogin){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context)=> const HomeScreen()),
        );
      }else{
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context)=> const HomeScreen()),
        );
      }
    } 
    // Future.delayed(const Duration(seconds: 2), () {

    //   bool? isLogin =prefs.getBool('isLogin');
    //   // Navigator.pushReplacement(
    //   //   context,
    //   //   MaterialPageRoute(builder: (context) => const LoginScreen()),
    //   // );
    // });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.deepOrange,
          Colors.orange,
        ]
      ),
      ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            children: [
              Icon(Icons.adb, size: 100, color: Colors.white),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
