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

  factory Note.fromMap(String id, Map<String, dynamic> data) => Note(
        id: id,
        title: data['title'] ?? '',
        description: data['description'] ?? '',
        category: data['category'] ?? 'Geral',
        createdAt: data['createdAt'] != null
            ? DateTime.parse(data['createdAt'])
            : DateTime.now(),
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'category': category,
        'createdAt': createdAt.toIso8601String(),
      };
}
