import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/core/account/account_files_data_source.dart';
import 'package:myapp/core/account/account_files_repository.dart';

class _MockAccountFilesDataSource extends Mock
    implements AccountFilesDataSource {}

void main() {
  late AccountFilesDataSource dataSource;
  late AccountFilesRepository repository;

  setUp(() {
    dataSource = _MockAccountFilesDataSource();
    repository = AccountFilesRepositoryImpl(dataSource);
  });

  test('delegates file deletion to the data source', () async {
    when(() => dataSource.deleteUserFiles('user-1')).thenAnswer((_) async {});

    await repository.deleteUserFiles('user-1');

    verify(() => dataSource.deleteUserFiles('user-1')).called(1);
  });

  test('rethrows data source errors', () async {
    when(
      () => dataSource.deleteUserFiles('user-1'),
    ).thenThrow(Exception('storage unavailable'));

    await expectLater(
      repository.deleteUserFiles('user-1'),
      throwsA(isA<Exception>()),
    );
  });
}
