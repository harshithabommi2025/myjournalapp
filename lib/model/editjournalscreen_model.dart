import 'package:myjournalapp/model/journalentry.dart';

class EditJournalScreenModel {
  JournalEntry? entryOriginal;
  JournalEntry entryEdited;
  bool isSaving = false;

  EditJournalScreenModel({this.entryOriginal})
    : entryEdited = entryOriginal != null
          ? JournalEntry.copy(entryOriginal)
          : JournalEntry();

  String? titleValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Title cannot be empty';
    } else if (value.length < 3) {
      return 'Title must be at least 3 characters long';
    } else if (value.length > 100) {
      return 'Title cannot be more than 100 characters long';
    }
    return null;
  }

  String? contentValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Content cannot be empty';
    } //check if content has at least 10 words
    final wordCount = value.trim().split(RegExp(r'\s+')).length;
    if (wordCount < 5) {
      return 'Content must be at least 10 words long';
    }
    return null;
  }

  String? keywordsValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Keywords cannot be empty';
    }
    //split by commas and trim whitespace
    final keywords = value.split(RegExp(r'[,\s]+'));
    // remove empty keywords
    keywords.removeWhere((keyword) => keyword.isEmpty);
    if (keywords.isEmpty) {
      return 'Please enter at least two keywords, separated by commas';
    }
    return null;
  }

  void saveTitle(String? value) {
    if (value != null) {
      entryEdited.title = value;
    }
  }

  void saveContent(String? value) {
    if (value != null) {
      entryEdited.content = value;
    }
  }

  void saveKeywords(String? value) {
    if (value != null) {
      entryEdited.keywords = value
          .split(RegExp(r'[,\s]+'))
          .map((keyword) => keyword.trim())
          .toList();
    }
  }
}
