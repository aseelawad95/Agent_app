import 'package:agent_app/features/profile/domain/entities/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  UserModel({
    required this.id,
    required this.userName,
    required this.email,
    required this.phoneNumber,
    this.isBlocked,
    this.role,
    this.city,
    this.street,
  });

  final String id;
  final String userName;
  final String email;
  final String phoneNumber;
  final bool? isBlocked;
  final String? role;
  final String? city;
  final String? street;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  User toEntity() {
    return User(
      id: id,
      userName: userName,
      email: email,
      phoneNumber: phoneNumber,
      isBlocked: isBlocked ?? false,
      role: role ?? '',
      city: city,
      street: street ?? '',
    );
  }
}