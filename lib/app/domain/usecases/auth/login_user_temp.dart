import 'package:equatable/equatable.dart';
import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/user.dart';
import 'package:srms/app/domain/repositories/auth_repository.dart';

/// Use case for logging in a user
class LoginUser implements UseCase<User, LoginUserParams> {
  const LoginUser(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<User, Failure>> call(LoginUserParams params) async {
    return await _repository.login(
      email: params.email,
      password: params.password,
    );
  }
}

/// Parameters for the LoginUser use case
class LoginUserParams extends Equatable {
  const LoginUserParams({
    required this.email,
    required this.password,
  });

  final String email;
  final String password;

  @override
  List<Object> get props => [email, password];
}
