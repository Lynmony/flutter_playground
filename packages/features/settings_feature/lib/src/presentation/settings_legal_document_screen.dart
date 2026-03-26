import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../l10n/settings_l10n.dart';
import '../routing/settings_routes.dart';

class SettingsLegalDocumentScreen extends StatefulWidget {
  const SettingsLegalDocumentScreen({
    required this.documentType,
    required this.url,
    super.key,
  });

  final SettingsLegalDocumentType documentType;
  final Uri url;

  @override
  State<SettingsLegalDocumentScreen> createState() =>
      _SettingsLegalDocumentScreenState();
}

class _SettingsLegalDocumentScreenState
    extends State<SettingsLegalDocumentScreen> {
  late final WebViewController _controller;
  var _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) {
              setState(() {
                _isLoading = false;
              });
            }
          },
        ),
      )
      ..loadRequest(widget.url);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.settingsL10n;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight,
        title: Text(switch (widget.documentType) {
          SettingsLegalDocumentType.termsAndConditions =>
            l10n.termsAndConditionsLabel,
          SettingsLegalDocumentType.privacyPolicy => l10n.privacyPolicyLabel,
        }),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Align(
              alignment: Alignment.topCenter,
              child: LinearProgressIndicator(),
            ),
          if (_isLoading)
            Align(
              alignment: Alignment.center,
              child: Text(l10n.legalScreenLoadingLabel),
            ),
        ],
      ),
    );
  }
}
