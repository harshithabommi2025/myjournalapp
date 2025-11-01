import 'package:cloud_firestore/cloud_firestore.dart';

enum JournalEntryKey { title, content, uid, createdAt, email, docId, keywords }

class JournalEntry {
  String title;
  String content;
  String uid;
  DateTime createdAt;
  String email;
  String docId; // Document ID in Firestore
  List<String> keywords;

  JournalEntry({
    this.title = '',
    this.content = '',
    this.uid = '',
    this.email = '',
    this.docId = '',
  }) : createdAt = DateTime.now(),
       keywords = [];

  void setDocId(String id) {
    docId = id;
  }

  JournalEntry.copy(JournalEntry other)
    : title = other.title,
      content = other.content,
      uid = other.uid,
      email = other.email,
      createdAt = DateTime.fromMillisecondsSinceEpoch(
        other.createdAt.millisecondsSinceEpoch,
      ),
      docId = other.docId,
      keywords = List.from(other.keywords); //deep copy of keywords

  JournalEntry.fromFirestore({required Map<String, dynamic> data, required id})
    : title = data[JournalEntryKey.title.name] ?? '',
      content = data[JournalEntryKey.content.name] ?? '',
      uid = data[JournalEntryKey.uid.name] ?? '',
      email = data[JournalEntryKey.email.name] ?? '',
      createdAt = _parseCreateAt(data[JournalEntryKey.createdAt.name]),
      docId = id,
      keywords = List<String>.from(data[JournalEntryKey.keywords.name] ?? []);
  Map<String, dynamic> toFirestore() {
    return {
      JournalEntryKey.title.name: title,
      JournalEntryKey.content.name: content,
      JournalEntryKey.uid.name: uid,
      JournalEntryKey.email.name: email,
      JournalEntryKey.createdAt.name: createdAt,
      JournalEntryKey.keywords.name: keywords,
    };
  }

  static DateTime _parseCreateAt(dynamic timestampData) {
    if (timestampData == null || timestampData is! Timestamp) {
      return DateTime.now();
    }
    return DateTime.fromMillisecondsSinceEpoch(
      timestampData.millisecondsSinceEpoch,
    );
  }
}
