import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'settings_failure.dart';

enum SettingsStatus { loading, ready }

class SettingsState extends Equatable {
  const SettingsState({
    this.status = SettingsStatus.loading,
    this.themeMode = ThemeMode.system,
    this.localeOverride,
    this.appVersion = '',
    this.termsAndConditionsUrl = '',
    this.privacyPolicyUrl = '',
    this.failure,
  });

  final SettingsStatus status;
  final ThemeMode themeMode;
  final Locale? localeOverride;
  final String appVersion;
  final String termsAndConditionsUrl;
  final String privacyPolicyUrl;
  final SettingsFailure? failure;

  SettingsState copyWith({
    SettingsStatus? status,
    ThemeMode? themeMode,
    Object? localeOverride = _sentinel,
    String? appVersion,
    String? termsAndConditionsUrl,
    String? privacyPolicyUrl,
    SettingsFailure? failure,
    bool clearFailure = false,
  }) {
    return SettingsState(
      status: status ?? this.status,
      themeMode: themeMode ?? this.themeMode,
      localeOverride: identical(localeOverride, _sentinel)
          ? this.localeOverride
          : localeOverride as Locale?,
      appVersion: appVersion ?? this.appVersion,
      termsAndConditionsUrl:
          termsAndConditionsUrl ?? this.termsAndConditionsUrl,
      privacyPolicyUrl: privacyPolicyUrl ?? this.privacyPolicyUrl,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => [
    status,
    themeMode,
    localeOverride,
    appVersion,
    termsAndConditionsUrl,
    privacyPolicyUrl,
    failure,
  ];
}

const _sentinel = Object();
