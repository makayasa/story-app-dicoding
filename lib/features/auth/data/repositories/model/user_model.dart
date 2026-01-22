import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app_dicoding/features/auth/domain/entities/user.dart';

// part '../data/user_model.freezed.dart';
// part '../data/user_model.g.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String userId,
    // required String email,
    required String name,
    required String token,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  User toEntity() => User(id: userId, name: name, token: token);
}
