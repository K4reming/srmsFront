import 'package:equatable/equatable.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/domain/entities/cart.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/repositories/cart_repository.dart';

/// Use case for adding an item to the cart
class AddToCart implements UseCase<Cart, AddToCartParams> {
  const AddToCart(this._repository);

  final CartRepository _repository;

  @override
  Future<Result<Cart, Failure>> call(AddToCartParams params) async {
    return await _repository.addItem(
      params.menuItem,
      quantity: params.quantity,
      specialInstructions: params.specialInstructions,
    );
  }
}

/// Parameters for AddToCart use case
class AddToCartParams extends Equatable {
  const AddToCartParams({
    required this.menuItem,
    this.quantity = 1,
    this.specialInstructions,
  });

  final MenuItem menuItem;
  final int quantity;
  final String? specialInstructions;

  @override
  List<Object?> get props => [menuItem, quantity, specialInstructions];
}
