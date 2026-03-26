import 'package:flutter/material.dart';

class SettingsInfoTile extends StatelessWidget {
  const SettingsInfoTile({
    required this.title,
    required this.value,
    this.leading,
    this.subtitle,
    super.key,
  });

  final String title;
  final String value;
  final Widget? leading;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: leading,
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: Text(value, style: valueStyle),
    );
  }
}
