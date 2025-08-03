import 'package:equatable/equatable.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';

/// Use case for updating item quantity in cart
class UpdateCartItemQuantity
    implements UseCase<Cart, UpdateCartItemQuantityParams> {
  const UpdateCartItemQuantity(this._repository);

  final CartRepository _repository;

  @override
  Future<Result<Cart, Failure>> call(
      UpdateCartItemQuantityParams params) async {
    return await _repository.updateItemQuantity(
        params.cartItemId, params.quantity);
  }
}

/// Parameters for UpdateCartItemQuantity use case
class UpdateCartItemQuantityParams extends Equatable {
  const UpdateCartItemQuantityParams({
    required this.cartItemId,
    required this.quantity,
  });

  final String cartItemId;
  final int quantity;

  @override
  List<Object?> get props => [cartItemId, quantity];
}
