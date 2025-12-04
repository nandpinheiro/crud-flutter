import 'dart:async';

import '../models/note.dart';

/// Serviço de dados em memória para anotações.
class NoteService {
  static final NoteService _instance = NoteService._internal();
  
  final List<Note> _notes = [];
  final StreamController<List<Note>> _controller = StreamController<List<Note>>.broadcast();

  NoteService._internal() {
    // Adicionar notas de teste para debug
    _notes.add(Note(
      id: '1',
      title: 'Bem-vindo!',
      description: 'Esta é uma nota de teste. Você pode editar, deletar ou criar novas notas.',
      category: 'Geral',
      createdAt: DateTime.now(),
    ));
    _emit();
  }

  factory NoteService() {
    return _instance;
  }

  void _emit() => _controller.add(List.unmodifiable(_notes));

  Stream<List<Note>> streamNotes() => _controller.stream;

  Future<void> createNote(Note note) async {
    final newNote = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: note.title,
      description: note.description,
      category: note.category,
      createdAt: DateTime.now(),
    );
    _notes.add(newNote);
    _emit();
  }

  Future<void> updateNote(Note note) async {
    final idx = _notes.indexWhere((e) => e.id == note.id);
    if (idx != -1) {
      _notes[idx] = note;
      _emit();
    }
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((e) => e.id == id);
    _emit();
  }

  Future<Note?> getNote(String id) async {
    try {
      return _notes.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Note> searchNotes(String query) {
    final q = query.toLowerCase();
    return _notes
        .where((note) =>
            note.title.toLowerCase().contains(q) ||
            note.description.toLowerCase().contains(q))
        .toList();
  }

  List<String> getCategories() {
    final categories = <String>{'Geral'};
    for (var note in _notes) {
      categories.add(note.category);
    }
    return categories.toList();
  }

  void dispose() {
    _controller.close();
  }
}
