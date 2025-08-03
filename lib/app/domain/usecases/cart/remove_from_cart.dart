import 'package:equatable/equatable.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';

/// Use case for removing an item from cart
class RemoveFromCart implements UseCase<Cart, RemoveFromCartParams> {
  const RemoveFromCart(this._repository);

  final CartRepository _repository;

  @override
  Future<Result<Cart, Failure>> call(RemoveFromCartParams params) async {
    return await _repository.removeItem(params.cartItemId);
  }
}

/// Parameters for RemoveFromCart use case
class RemoveFromCartParams extends Equatable {
  const RemoveFromCartParams({
    required this.cartItemId,
  });

  final String cartItemId;

  @override
  List<Object?> get props => [cartItemId];
}
