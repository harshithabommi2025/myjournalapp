// ignore_for_file: avoid_print

import 'package:flutter/cupertino.dart';
import 'package:myjournalapp/view/show_alert.dart';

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
}

// // ignore_for_file: avoid_print

// import 'package:flutter/material.dart';
// import 'package:myjournalapp/view/show_alert.dart';
// import '../view/home_screen.dart';
// import '../view/editjournal_screen.dart';
// import 'firebase_controller.dart';

// class HomeScreenController {
//   final HomeScreenState state;

//   HomeScreenController(this.state);

//   void signOut() async {
//     await firebaseSignOut();
//   }

//   void onPressedCreateNewEntry() {
//     Navigator.pushNamed(state.context, EditJournalScreen.routeName);
//   }

//   Future<void> loadJournalEntries() async {
//     print('Starting to load journal entries...');
//     try {
//       state.model.journalEntries = await fetchJournalEntries();
//       state.model.isLoading = false;
//       print(
//         'Successfully loaded ${state.model.journalEntries.length} journal entries',
//       );
//       state.callSetState(() {
//         // Trigger to rebuild to update the UI with the fetched journal entries
//       });
//     } catch (e) {
//       state.model.isLoading = false;
//       state.model.journalEntries = [];
//       print('Error loading journal entries: $e');
//       state.callSetState(() {});
//       if (state.mounted) {
//         showAlertMessage(
//           context: state.context,
//           message: 'Failed to load journal entries: $e',
//         );
//       }
//     }
//   }
// }
