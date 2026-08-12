import 'dart:convert';

class User {
  int id;
  String name;
  String email;
  String gender;
  String status;
  User({this.id = 0, this.name = '', this.email = '', this.gender = '', this.status = ''});

  User copyWith({int? id, String? name, String? email, String? gender, String? status}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name, 'email': email, 'gender': gender, 'status': status};
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: (map['id'] ?? 0) as int,
      name: (map['name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      gender: (map['gender'] ?? '') as String,
      status: (map['status'] ?? '') as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) => User.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, gender: $gender, status: $status)';
  }

  @override
  bool operator ==(covariant User other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.email == email &&
        other.gender == gender &&
        other.status == status;
  }

  @override
  int get hashCode {
    return id.hashCode ^ name.hashCode ^ email.hashCode ^ gender.hashCode ^ status.hashCode;
  }
}
