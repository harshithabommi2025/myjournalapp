import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/journalentry.dart';

User? currentUser;

const String journalCollection = 'journals';

// add journal entry to Firestore
Future<String> addJournalEntry(JournalEntry entry) async {
  if (currentUser == null) {
    throw Exception('User not authenticated');
  }
  final docRef = await FirebaseFirestore.instance
      .collection(journalCollection)
      .add(entry.toFirestore());
  return docRef.id;
}

Future<List<JournalEntry>> fetchJournalEntries() async {
  if (currentUser == null) {
    throw Exception('User not authenticated');
  }
  final querySnapshot = await FirebaseFirestore.instance
      .collection(journalCollection)
      .where(JournalEntryKey.uid.name, isEqualTo: currentUser!.uid)
      .orderBy(JournalEntryKey.createdAt.name, descending: true)
      .get();

  return querySnapshot.docs.map((doc) {
    return JournalEntry.fromFirestore(data: doc.data(), id: doc.id);
  }).toList();
}

Future<void> firebaseSignIn({
  required String email,
  required String password,
}) async {
  await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
}

Future<void> firebaseCreateUser({
  required String email,
  required String password,
}) async {
  await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );
}

Future<void> firebaseSignOut() async {
  await FirebaseAuth.instance.signOut();
}

Future<void> updateJournalEntryInFirestore(JournalEntry entry) async {
  if (currentUser == null) {
    throw Exception('User not authenticated');
  }
  await FirebaseFirestore.instance
      .collection(journalCollection)
      .doc(entry.docId)
      .update(entry.toFirestore());
}
