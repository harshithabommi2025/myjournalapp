import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../controller/firebase_controller.dart';
import 'home_screen.dart';
import 'signin_screen.dart';

class StartDispatcher extends StatelessWidget {
  static const String routeName = '/start_dispatcher';

  const StartDispatcher({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      initialData: null,
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasData && snapshot.data != null) {
          currentUser = snapshot.data;
          return const HomeScreen();
        } else {
          currentUser = null;
          return const SignInScreen();
        }
      },
    );
  }
}
