import '../domain/visa_catalogue_repository.dart';
import '../domain/visa_category.dart';
import 'visa_catalogue_local_data_source.dart';

class VisaCatalogueRepositoryImpl implements VisaCatalogueRepository {
  const VisaCatalogueRepositoryImpl(this._dataSource);

  final VisaCatalogueLocalDataSource _dataSource;

  @override
  List<VisaCategoryGroup> getGroups() => _dataSource.groups();
}
