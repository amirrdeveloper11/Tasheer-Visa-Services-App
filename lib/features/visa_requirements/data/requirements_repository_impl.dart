import '../domain/requirement_set.dart';
import '../domain/requirements_repository.dart';
import 'requirements_local_data_source.dart';

class RequirementsRepositoryImpl implements RequirementsRepository {
  const RequirementsRepositoryImpl(this._dataSource);

  final RequirementsLocalDataSource _dataSource;

  @override
  List<RequirementSet> getSets() => _dataSource.sets();
}
