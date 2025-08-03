import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';

/// Use case for getting the current cart
class GetCart implements UseCase<Cart, NoParams> {
  const GetCart(this._repository);

  final CartRepository _repository;

  @override
  Future<Result<Cart, Failure>> call(NoParams params) async {
    return await _repository.getCurrentCart();
  }
}
