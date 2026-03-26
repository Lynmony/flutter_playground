abstract final class SettingsRoutes {
  static const root = '/settings';
  static const legalSegment = 'legal';
  static const legalDocumentPathParameter = 'documentType';

  static String legalPath(String documentType) =>
      '$root/$legalSegment/$documentType';
}

enum SettingsLegalDocumentType {
  termsAndConditions('terms'),
  privacyPolicy('privacy');

  const SettingsLegalDocumentType(this.segment);

  final String segment;
}

SettingsLegalDocumentType? parseSettingsLegalDocumentType(String? value) {
  for (final type in SettingsLegalDocumentType.values) {
    if (type.segment == value) {
      return type;
    }
  }

  return null;
}
