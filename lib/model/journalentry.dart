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

  Map<String, dynamic> toFirestore() {
    return {
      JournalEntryKey.title.name: title,
      JournalEntryKey.content.name: content,
      JournalEntryKey.uid.name: uid,
      JournalEntryKey.email.name: email,
      JournalEntryKey.createdAt.name: createdAt,
      JournalEntryKey.docId.name: docId,
      JournalEntryKey.keywords.name: keywords,
    };
  }
}
