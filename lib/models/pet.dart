class Pet {
  final int? id;
  final String name;
  final String type;

  Pet({this.id, required this.name, required this.type});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
    };
  }
}
