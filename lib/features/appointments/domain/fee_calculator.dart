import '../../../core/domain/localized_text.dart';
import '../../additional_services/domain/additional_service.dart';

class FeeLine {
  const FeeLine(this.label, this.amount);

  final LocalizedText label;
  final int amount;
}

class FeeBreakdown {
  const FeeBreakdown(this.lines);

  final List<FeeLine> lines;

  int get total => lines.fold(0, (sum, l) => sum + l.amount);
}

/// Prototype fees in DEMO UNITS. Never USD/SAR, never official, never merged
/// with published KSA Visa platform fee references.
class FeeCalculator {
  const FeeCalculator(this._extras);

  static const int visaFeePerApplicant = 100;
  static const int serviceFee = 20;

  final List<AdditionalService> _extras;

  FeeBreakdown calculate({
    required int applicantCount,
    required Iterable<String> extraIds,
  }) {
    final selected = _extras.where((e) => extraIds.contains(e.id));
    return FeeBreakdown([
      FeeLine(
        LocalizedText('Visa fee (demo) × $applicantCount',
            'رسوم التأشيرة (تجريبية) × $applicantCount'),
        visaFeePerApplicant * applicantCount,
      ),
      const FeeLine(
          LocalizedText('Service fee (demo)', 'رسوم الخدمة (تجريبية)'),
          serviceFee),
      for (final e in selected) FeeLine(e.name, e.demoFee),
    ]);
  }
}
