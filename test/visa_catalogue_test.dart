import 'package:flutter_test/flutter_test.dart';
import 'package:tasheer/core/enums/source_type.dart';
import 'package:tasheer/features/visa_services/data/visa_catalogue_local_data_source.dart';

void main() {
  final groups = const VisaCatalogueLocalDataSource().groups();

  test('catalogue has the five national-portal groups plus MOFA', () {
    expect(groups.map((g) => g.id),
        ['visit', 'transit', 'work', 'hajj', 'other', 'mofa']);
  });

  test('option ids are unique and names are bilingual', () {
    final options = groups.expand((g) => g.options).toList();
    expect(options.map((o) => o.id).toSet().length, options.length);
    expect(options.every((o) => o.nameAr.isNotEmpty && o.nameEn.isNotEmpty),
        isTrue);
    expect(options.length, 23);
  });

  test('every group carries dated, scoped provenance', () {
    for (final group in groups) {
      expect(
          group.source.scope,
          group.id == 'mofa'
              ? SourceScope.mofaService
              : SourceScope.nationalPlatform);
      expect(group.source.checkedAt, '2026-11-06');
      expect(group.source.limitations, isNotNull);
    }
  });
}
