import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasheer/features/onboarding/presentation/onboarding_provider.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('starts incomplete, persists completion, and can reset', () async {
    final prefs = await SharedPreferences.getInstance();
    final provider = OnboardingProvider(prefs);
    expect(provider.completed, isFalse);
    await provider.complete();
    expect(OnboardingProvider(prefs).completed, isTrue);
    await provider.reset();
    expect(OnboardingProvider(prefs).completed, isFalse);
  });
}
