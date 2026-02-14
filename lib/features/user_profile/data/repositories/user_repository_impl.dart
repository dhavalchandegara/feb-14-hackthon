import 'package:dartz/dartz.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../models/user_model.dart';
import 'dart:async';

class UserRepositoryImpl implements UserRepository {
  // Simulating a local database or remote server latency
  UserEntity _mockUser = const UserModel(
    id: '1',
    name: AppConstants.mockName,
    email: AppConstants.mockEmail,
    phone: AppConstants.mockPhone,
    gender: 'Male',
    bio: AppConstants.mockBio,
    avatarUrl: AppConstants.mockAvatarUrl,
  );

  @override
  Future<Either<Failure, UserEntity>> getUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate latency
    return Right(_mockUser);
  }

  @override
  Future<Either<Failure, UserEntity>> updateUserProfile(UserEntity user) async {
    await Future.delayed(const Duration(milliseconds: 1500)); // Simulate network call
    try {
      // In a real app, validation would happen here or on the server
      _mockUser = user;
      return Right(_mockUser);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
