import 'package:flutter/material.dart';
import '../view/home_screen.dart';
import 'firebase_controller.dart';

class HomeScreenController {
  final HomeScreenState state;

  HomeScreenController(this.state);

  Future<void> signOut() async {
    await firebaseSignOut();
    currentUser = null;
    if (state.mounted) {
      Navigator.of(
        state.context,
      ).pushNamedAndRemoveUntil('/start', (route) => false);
    }
  }
}
