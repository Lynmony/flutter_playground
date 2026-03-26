import 'package:flutter/material.dart';

import 'l10n/home_l10n.dart';

class SampleDetailsScreen extends StatelessWidget {
  const SampleDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.homeL10n;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight,
        title: Text(l10n.sampleDetailsTitle),
      ),
      body: Center(child: Text(l10n.sampleDetailsDescription)),
    );
  }
}
