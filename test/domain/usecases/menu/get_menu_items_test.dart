import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:srms/app/core/utils/result.dart';
import 'package:srms/app/core/error/failures.dart';
import 'package:srms/app/domain/entities/menu_item.dart';
import 'package:srms/app/domain/repositories/menu_repository.dart';
import 'package:srms/app/domain/usecases/menu/get_menu_items.dart';

// Mock repository
class MockMenuRepository extends Mock implements MenuRepository {}

void main() {
  late GetMenuItems useCase;
  late MockMenuRepository mockRepository;

  setUp(() {
    mockRepository = MockMenuRepository();
    useCase = GetMenuItems(mockRepository);
  });

  group('GetMenuItems', () {
    final testMenuItems = [
      MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 10.99,
        category: 'Test Category',
        isAvailable: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    ];

    test('should get menu items from repository', () async {
      // arrange
      when(mockRepository.getMenuItems())
          .thenAnswer((_) async => Result.success(testMenuItems));

      // act
      final result = await useCase();

      // assert
      expect(result.isSuccess, true);
      expect(result.value, testMenuItems);
      verify(mockRepository.getMenuItems());
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when repository fails', () async {
      // arrange
      const failure = ServerFailure('Server error');
      when(mockRepository.getMenuItems())
          .thenAnswer((_) async => Result.failure(failure));

      // act
      final result = await useCase();

      // assert
      expect(result.isFailure, true);
      expect(result.error, failure);
    });
  });
}
