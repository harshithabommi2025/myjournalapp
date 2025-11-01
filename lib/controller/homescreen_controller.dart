// ignore_for_file: avoid_print

import 'package:flutter/cupertino.dart';
import 'package:myjournalapp/view/show_alert.dart';

import '../model/journalentry.dart';
import '../view/editjournal_screen.dart';
import '../view/home_screen.dart';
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

  Future<void> loadJournalEntries() async {
    try {
      state.model.journalEntries = await fetchJournalEntries();
      state.callSetState(() {});
    } catch (e) {
      state.callSetState(() {});
      state.model.journalEntries = [];
      print('Error loading journal entries: $e');
      if (state.mounted) {
        showAlertMessage(
          context: state.context,
          message: 'Failed to load journal entries: $e',
        );
      }
    }
  }

  void onTapEntry(JournalEntry entry) {
    Navigator.pushNamed(
      state.context,
      EditJournalScreen.routeName,
      arguments: entry,
    );
  }
}
