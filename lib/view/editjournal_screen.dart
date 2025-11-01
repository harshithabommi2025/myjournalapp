import 'package:flutter/material.dart';
import 'package:myjournalapp/controller/editjournalscreen_controller.dart';
import 'package:myjournalapp/model/editjournalscreen_model.dart';
import 'package:myjournalapp/model/journalentry.dart';

class EditJournalScreen extends StatefulWidget {
  static const String routeName = '/editJournalScreen';
  final JournalEntry? entry;
  final String screenTitle;

  const EditJournalScreen({super.key, this.entry})
    : screenTitle = entry == null ? 'Create New Entry' : 'Edit Journal Entry';

  @override
  EditJournalScreenState createState() => EditJournalScreenState();
}

class EditJournalScreenState extends State<EditJournalScreen> {
  late EditJournalScreenModel model;
  late EditJournalScreenController controller;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    model = EditJournalScreenModel(entryOriginal: widget.entry);
    controller = EditJournalScreenController(this);
  }

  void callSetState(fn) {
    if (mounted) {
      setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.screenTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: controller.onPressedSaveEntry,
          ),
        ],
      ),
      body: model.isSaving
          ? const Center(child: CircularProgressIndicator())
          : editJournalForm(),
    );
  }

  Widget editJournalForm() {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Title'),
              initialValue: model.entryEdited.title,
              validator: model.titleValidator,
              onSaved: model.saveTitle,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Content'),
              initialValue: model.entryEdited.content,
              maxLines: 10,
              validator: model.contentValidator,
              onSaved: model.saveContent,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Keywords'),
              initialValue: model.entryEdited.keywords.join(', '),
              maxLines: 2,
              validator: model.keywordsValidator,
              onSaved: model.saveKeywords,
            ),
          ],
        ),
      ),
    );
  }
}
