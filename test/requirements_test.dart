import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasheer/features/visa_requirements/data/requirements_local_data_source.dart';
import 'package:tasheer/features/visa_requirements/data/requirements_repository_impl.dart';
import 'package:tasheer/features/visa_requirements/presentation/requirements_provider.dart';

void main() {
  const repo = RequirementsRepositoryImpl(RequirementsLocalDataSource());

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('all item ids are unique and every text is bilingual', () {
    final items = repo.getSets().expand((s) => s.items).toList();
    expect(items.map((i) => i.id).toSet().length, items.length);
    expect(items.every((i) => i.text.en.isNotEmpty && i.text.ar.isNotEmpty),
        isTrue);
  });

  test('every set has a dated source and at least one warning', () {
    for (final set in repo.getSets()) {
      expect(set.source.checkedAt, '2026-11-06');
      expect(set.warnings, isNotEmpty);
    }
  });

  test('Family Visit keeps the six published sponsor conditions', () {
    final fv = repo.getSets().firstWhere((s) => s.id == 'family_visit');
    expect(fv.items, hasLength(6));
  });

  test('checklist progress persists across provider instances', () async {
    final prefs = await SharedPreferences.getInstance();
    final provider = RequirementsProvider(repo, prefs);
    final set = provider.byId('personal_visit')!;
    expect(provider.progress(set), 0);
    await provider.setPrepared('pv_form', true);
    await provider.setPrepared('pv_arabic', true);
    expect(provider.preparedCount(set), 2);
    expect(provider.progress(set), 0.5);
    final reloaded = RequirementsProvider(repo, prefs);
    expect(reloaded.isPrepared('pv_form'), isTrue);
    await reloaded.setPrepared('pv_form', false);
    expect(reloaded.preparedCount(set), 1);
  });
}
