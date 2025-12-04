class Note {
  String id;
  String title;
  String description;
  String category; // Trabalho, Estágio, Faculdade, etc.
  DateTime createdAt;

  Note({
    this.id = '',
    required this.title,
    required this.description,
    this.category = 'Geral',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Note.fromMap(String id, Map<String, dynamic> data) {
    // createdAt in Firestore may be a Timestamp
    DateTime created;
    final raw = data['createdAt'] ?? data['createdAt'];
    try {
      if (raw == null) {
        created = DateTime.now();
      } else if (raw is DateTime) {
        created = raw;
      } else if (raw is String) {
        created = DateTime.parse(raw);
      } else if (raw is Map && raw.containsKey('_seconds')) {
        // In some JSON serializations
        created = DateTime.fromMillisecondsSinceEpoch((raw['_seconds'] ?? 0) * 1000);
      } else {
        // Timestamp from cloud_firestore comes as Timestamp type; convert via toDate()
        try {
          created = (raw as dynamic).toDate();
        } catch (_) {
          created = DateTime.now();
        }
      }
    } catch (_) {
      created = DateTime.now();
    }

    // Suporta tanto campos em minúsculas quanto maiúsculas
    final title = data['title'] ?? data['Titulo'] ?? '';
    final description = data['description'] ?? data['Descricao'] ?? '';
    final category = data['category'] ?? data['Categoria'] ?? 'Geral';

    return Note(
      id: id,
      title: title,
      description: description,
      category: category,
      createdAt: created,
    );
  }

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'category': category,
        'createdAt': createdAt.toIso8601String(),
      };
}
