import 'package:eduction/Home/pages/classes.dart';

class Teacher {
  String name;
  String password;
  String email;
  int id;
  List<Map<String, dynamic>> course;
  List<Map<String, dynamic>> carts;
  List<Map<String, dynamic>> rells;
  Section? section;

  String category;

  Teacher({
    required this.name,
    required this.password,
    required this.email,
    required this.id,
    List<Map<String, dynamic>>? course,
    List<Map<String, dynamic>>? carts,
    List<Map<String, dynamic>>? rells,
     this.section,
    this.category = '',
  }) : course = course ?? [],
       carts = carts ?? [],
       rells = rells ?? [];

  /// Create a Teacher from a JSON map.
  factory Teacher.fromJson(Map<String, dynamic> json) {
    List<Map<String, dynamic>> _readList(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return value
            .map(
              (e) =>
                  e is Map ? Map<String, dynamic>.from(e) : <String, dynamic>{},
            )
            .toList();
      }
      return [];
    }

    return Teacher(
      name: json['name']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(json['id']?.toString() ?? '') ?? 0,
      course: _readList(json['course']),
      carts: _readList(json['carts']),
      rells: _readList(json['rells']),
      category: json['category']?.toString() ?? '',
    );
  }

  /// Convert Teacher to JSON map.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'password': password,
      'email': email,
      'id': id,
      'course': course,
      'carts': carts,
      'rells': rells,
      'category': category,
    };
  }

  /// Convenience copyWith method.
  Teacher copyWith({
    String? name,
    String? password,
    String? email,
    int? id,
    List<Map<String, dynamic>>? course,
    List<Map<String, dynamic>>? carts,
    List<Map<String, dynamic>>? rells,
    String? category,
  }) {
    return Teacher(
      name: name ?? this.name,
      password: password ?? this.password,
      email: email ?? this.email,
      id: id ?? this.id,
      course: course ?? List<Map<String, dynamic>>.from(this.course),
      carts: carts ?? List<Map<String, dynamic>>.from(this.carts),
      rells: rells ?? List<Map<String, dynamic>>.from(this.rells),
      category: category ?? this.category,
    );
  }

  @override
  String toString() {
    return 'Teacher(name: $name, email: $email, id: $id, category: $category)';
  }
}
