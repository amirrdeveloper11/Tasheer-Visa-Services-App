/// A bilingual string. Used for data content; UI chrome lives in ARB files.
class LocalizedText {
  const LocalizedText(this.en, this.ar);

  final String en;
  final String ar;

  String resolve(String languageCode) => languageCode == 'ar' ? ar : en;
}
