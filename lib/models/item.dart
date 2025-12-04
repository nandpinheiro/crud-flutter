class Item {
  String id;
  String title;
  String description;

  Item({this.id = '', required this.title, required this.description});

  factory Item.fromMap(String id, Map<String, dynamic> data) => Item(
        id: id,
        title: data['title'] ?? '',
        description: data['description'] ?? '',
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
      };
}
