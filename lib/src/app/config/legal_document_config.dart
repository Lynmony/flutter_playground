class LegalDocumentConfig {
  const LegalDocumentConfig({
    required this.termsAndConditionsUrl,
    required this.privacyPolicyUrl,
  });

  factory LegalDocumentConfig.placeholder() {
    return const LegalDocumentConfig(
      termsAndConditionsUrl: 'https://example.com/terms',
      privacyPolicyUrl: 'https://example.com/privacy',
    );
  }

  final String termsAndConditionsUrl;
  final String privacyPolicyUrl;
}
