import '../domain/centers_repository.dart';
import '../domain/visa_center.dart';
import 'centers_local_data_source.dart';

class CentersRepositoryImpl implements CentersRepository {
  const CentersRepositoryImpl(this._dataSource);

  final CentersLocalDataSource _dataSource;

  @override
  List<VisaCenter> getCenters() => _dataSource.centers();
}
