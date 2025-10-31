// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:myjournalapp/controller/firebase_controller.dart';
import 'package:myjournalapp/view/editjournal_screen.dart';
import 'package:myjournalapp/view/show_alert.dart';

class EditJournalScreenController {
  final EditJournalScreenState state;

  EditJournalScreenController(this.state);

  void onPressedSaveEntry() async {
    FormState? currentState = state.formKey.currentState;
    if (currentState == null) return;

    if (!currentState.validate()) return;

    currentState.save();

    print('Saving entry: ${state.model.entryEdited}');
    print('Content: ${state.model.entryEdited.content}');
    print('Keywords: ${state.model.entryEdited.keywords.join(', ')}');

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
      }
    } catch (e) {
      print('Error saving journal entry: $e');
      if (state.mounted) {
        // Show error alert
        showAlertMessage(
          context: state.context,
          message: 'Error saving entry: $e',
        );
      }
    }
  }
}
