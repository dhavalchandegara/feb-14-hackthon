import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

class UpdateUserProfile implements UseCase<UserEntity, UpdateProfileParams> {
  final UserRepository repository;

  UpdateUserProfile(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(UpdateProfileParams params) async {
    return await repository.updateUserProfile(params.user);
  }
}

class UpdateProfileParams extends Equatable {
  final UserEntity user;

  const UpdateProfileParams(this.user);

  @override
  List<Object> get props => [user];
}
