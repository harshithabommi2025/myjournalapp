import 'package:flutter/material.dart';
import '../view/home_screen.dart';
import '../view/editjournal_screen.dart';
import 'firebase_controller.dart';

class HomeScreenController {
  final HomeScreenState state;

  HomeScreenController(this.state);

  void signOut() async {
    await firebaseSignOut();
  }

  void onPressedCreateNewEntry() {
    Navigator.pushNamed(state.context, EditJournalScreen.routeName);
  }
}
