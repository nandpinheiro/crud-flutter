import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note.dart';

class FirestoreNoteService {
  static final FirestoreNoteService _instance = FirestoreNoteService._internal();
  factory FirestoreNoteService() => _instance;
  FirestoreNoteService._internal();

  final CollectionReference _col = FirebaseFirestore.instance.collection('notes');

  Stream<List<Note>> streamNotes() {
    return _col.orderBy('createdAt', descending: true).snapshots().map((snap) =>
        snap.docs.map((doc) => Note.fromMap(doc.id, doc.data() as Map<String, dynamic>)).toList());
  }

  Future<void> createNote(Note note) async {
    final doc = {
      'title': note.title,
      'description': note.description,
      'category': note.category,
      'createdAt': FieldValue.serverTimestamp(),
    };
    await _col.add(doc);
  }

  Future<void> updateNote(Note note) async {
    await _col.doc(note.id).set({
      'title': note.title,
      'description': note.description,
      'category': note.category,
      'createdAt': note.createdAt.toUtc().toIso8601String(),
    }, SetOptions(merge: true));
  }

  Future<void> deleteNote(String id) async {
    await _col.doc(id).delete();
  }

  // Simple client-side search: fetch recent docs and filter locally
  Future<List<Note>> searchNotes(String query) async {
    final snap = await _col.orderBy('createdAt', descending: true).get();
    final all = snap.docs.map((d) => Note.fromMap(d.id, d.data() as Map<String, dynamic>)).toList();
    final q = query.toLowerCase();
    return all.where((n) => n.title.toLowerCase().contains(q) || n.description.toLowerCase().contains(q)).toList();
  }

  Future<List<String>> getCategories() async {
    final snap = await _col.get();
    final cats = <String>{};
    for (final d in snap.docs) {
      final map = d.data() as Map<String, dynamic>;
      final c = (map['category'] as String?) ?? 'Geral';
      cats.add(c);
    }
    return cats.toList();
  }
}
