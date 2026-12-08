import 'package:flutter_test/flutter_test.dart';
import 'package:tasheer/core/enums/source_type.dart';
import 'package:tasheer/features/centers/data/centers_local_data_source.dart';
import 'package:tasheer/features/centers/data/centers_repository_impl.dart';
import 'package:tasheer/features/centers/presentation/centers_provider.dart';

void main() {
  final centers = const CentersLocalDataSource().centers();

  test('only the Damascus demo center exists, with no invented details', () {
    expect(centers, hasLength(1));
    final c = centers.single;
    expect(c.isDemoRepresentation, isTrue);
    expect(c.district.en, 'Mazzeh');
    expect(c.streetAddress, isNull);
    expect(c.phone, isNull);
    expect(c.branchEmail, isNull);
    expect(c.workingHours, isNull);
  });

  test('every center source has a check date and scope', () {
    for (final s in centers.single.sources) {
      expect(s.checkedAt, '2026-11-06');
    }
    expect(centers.single.sources.map((s) => s.scope),
        contains(SourceScope.damascusCenter));
  });

  test('provider search matches English and Arabic, and byId works', () {
    final provider =
        CentersProvider(const CentersRepositoryImpl(CentersLocalDataSource()));
    expect(provider.filtered('en'), hasLength(1));
    provider.setQuery('mazzeh');
    expect(provider.filtered('en'), hasLength(1));
    provider.setQuery('المزة');
    expect(provider.filtered('ar'), hasLength(1));
    provider.setQuery('zzz');
    expect(provider.filtered('en'), isEmpty);
    expect(provider.byId('tasheer_damascus_demo'), isNotNull);
    expect(provider.byId('missing'), isNull);
  });
}
