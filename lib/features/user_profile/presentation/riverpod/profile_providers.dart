import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/update_user_profile.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl();
});

final getUserProfileProvider = Provider<GetUserProfile>((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetUserProfile(repository);
});

final updateUserProfileProvider = Provider<UpdateUserProfile>((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return UpdateUserProfile(repository);
});
