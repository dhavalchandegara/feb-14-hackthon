import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String bio;
  final String avatarUrl;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.bio,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [id, name, email, phone, gender, bio, avatarUrl];

  UserEntity copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? gender,
    String? bio,
    String? avatarUrl,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
