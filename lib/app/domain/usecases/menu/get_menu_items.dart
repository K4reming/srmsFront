import 'package:srms/app/core/usecases/usecase.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/repositories/menu_repository.dart';

/// Use case for getting all menu items
class GetMenuItems implements NoParamsUseCase<List<MenuItem>> {
  const GetMenuItems(this._repository);

  final MenuRepository _repository;

  @override
  Future<Result<List<MenuItem>, Failure>> call() async {
    return await _repository.getMenuItems();
  }
}
