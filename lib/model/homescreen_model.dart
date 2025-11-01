import 'package:firebase_auth/firebase_auth.dart';
import 'package:myjournalapp/model/journalentry.dart';

class HomeScreenModel {
  User user;
  List<JournalEntry>? journalEntries;
  HomeScreenModel(this.user);
}

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:myjournalapp/model/journalentry.dart';

// class HomeScreenModel {
//   User user;
//   List<JournalEntry> journalEntries = [];
//   bool isLoading = true;
//   HomeScreenModel(this.user);
// }
