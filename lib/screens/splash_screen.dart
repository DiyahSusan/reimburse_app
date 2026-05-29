import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _version = "0.0.0";

  @override
  void initState(){
    super.initState();
    _loadAppVersion();
    _goToLogin();
  }

  void _loadAppVersion(){
    PackageInfo.fromPlatform().then((info){
      if (mounted) {
        setState(() {
          _version = info.version;
        });
      }
    });
  }

  void _goToLogin(){
    Future.delayed(const Duration(seconds: 2), () {
      if(mounted){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FlutterLogo(size: 100),
            const SizedBox(height: 20),
            const Text(
              "Reimburse App",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Version $_version",
              style: const TextStyle(color: Colors.grey, fontSize:14),
            ),
          ],
        ),
      ),
    );
  }
}
