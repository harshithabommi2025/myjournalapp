// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:myjournalapp/controller/firebase_controller.dart';
import 'package:myjournalapp/view/editjournal_screen.dart';
import 'package:myjournalapp/view/home_screen.dart';
import 'package:myjournalapp/view/show_alert.dart';

class EditJournalScreenController {
  final EditJournalScreenState state;

  EditJournalScreenController(this.state);

  void onPressedSaveEntry() async {
    FormState? currentState = state.formKey.currentState;
    if (currentState == null) return;

    if (!currentState.validate()) return;

    currentState.save();

    state.callSetState(() {
      state.model.isSaving = true;
    });
    print('Progress indicator should be showing: ${state.model.isSaving}');

    try {
      if (state.model.entryOriginal == null) {
        // New entry
        state.model.entryEdited.uid = currentUser!.uid;
        state.model.entryEdited.email = currentUser!.email ?? 'no email';
        state.model.entryEdited.createdAt = DateTime.now();
        String docId = await addJournalEntry(state.model.entryEdited);
        state.model.entryEdited.setDocId(docId);
      } else {
        // Existing entry, keep the original ID
        state.model.entryEdited.createdAt = DateTime.now();
        await updateJournalEntryInFirestore(state.model.entryEdited);
      }

      state.model.entryOriginal = state.model.entryEdited;
      // state.callSetState(() {
      //   state.model.isSaving = false;
      // });
      // Navigate back to the previous screen
      if (state.mounted) {
        Navigator.pushNamed(state.context, HomeScreen.routeName);
      }
    } catch (e) {
      state.callSetState(() {
        state.model.isSaving = false;
      });
      print('Error saving entry: $e');
      if (state.mounted) {
        // Show error alert message if the state is still mounted
        showAlertMessage(
          context: state.context,
          message: 'Error saving journal entry: $e',
        );
      }
    }
  }
}
