import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/settings_app_info_repository.dart';
import '../data/settings_legal_documents.dart';
import '../data/settings_repository.dart';
import 'settings_failure.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required SettingsRepository repository,
    required SettingsAppInfoRepository appInfoRepository,
    required SettingsLegalDocuments legalDocuments,
  }) : _repository = repository,
       _appInfoRepository = appInfoRepository,
       _legalDocuments = legalDocuments,
       super(const SettingsState());

  final SettingsRepository _repository;
  final SettingsAppInfoRepository _appInfoRepository;
  final SettingsLegalDocuments _legalDocuments;

  Future<void> load() async {
    if (state.status != SettingsStatus.loading || state.failure != null) {
      emit(state.copyWith(status: SettingsStatus.loading, clearFailure: true));
    }

    var themeMode = ThemeMode.system;
    Locale? localeOverride;
    var didLoadPersistedSettings = true;

    try {
      themeMode = await _repository.loadThemeMode();
      localeOverride = _localeFromTag(await _repository.loadLocaleCode());
    } catch (_) {
      didLoadPersistedSettings = false;
      localeOverride = null;
    }

    String appVersion;
    try {
      appVersion = await _appInfoRepository.loadAppVersion();
    } catch (_) {
      appVersion = '';
    }

    emit(
      state.copyWith(
        status: SettingsStatus.ready,
        themeMode: themeMode,
        localeOverride: localeOverride,
        appVersion: appVersion,
        termsAndConditionsUrl: _legalDocuments.termsAndConditionsUrl.toString(),
        privacyPolicyUrl: _legalDocuments.privacyPolicyUrl.toString(),
        failure: didLoadPersistedSettings ? null : SettingsFailure.load,
        clearFailure: didLoadPersistedSettings,
      ),
    );
  }

  Future<void> updateThemeMode(ThemeMode themeMode) async {
    if (state.failure != null) {
      emit(state.copyWith(clearFailure: true));
    }

    try {
      await _repository.saveThemeMode(themeMode);
      emit(state.copyWith(themeMode: themeMode, clearFailure: true));
    } catch (_) {
      emit(state.copyWith(failure: SettingsFailure.saveThemeMode));
    }
  }

  Future<void> updateLocale(Locale? locale) async {
    if (state.failure != null) {
      emit(state.copyWith(clearFailure: true));
    }

    try {
      await _repository.saveLocaleCode(_localeToTag(locale));
      emit(state.copyWith(localeOverride: locale, clearFailure: true));
    } catch (_) {
      emit(state.copyWith(failure: SettingsFailure.saveLocale));
    }
  }

  Locale? _localeFromTag(String? localeTag) {
    if (localeTag == null || localeTag.isEmpty) {
      return null;
    }

    final subtags = localeTag
        .replaceAll('_', '-')
        .split('-')
        .where((subtag) => subtag.isNotEmpty)
        .toList();
    if (subtags.isEmpty) {
      return null;
    }

    final languageCode = subtags.first.toLowerCase();
    if (!_languageCodePattern.hasMatch(languageCode)) {
      return null;
    }

    String? scriptCode;
    String? countryCode;

    for (final subtag in subtags.skip(1)) {
      if (scriptCode == null && _scriptCodePattern.hasMatch(subtag)) {
        scriptCode =
            '${subtag[0].toUpperCase()}${subtag.substring(1).toLowerCase()}';
        continue;
      }

      if (countryCode == null && _countryCodePattern.hasMatch(subtag)) {
        countryCode = subtag.toUpperCase();
      }
    }

    return Locale.fromSubtags(
      languageCode: languageCode,
      scriptCode: scriptCode,
      countryCode: countryCode,
    );
  }

  String? _localeToTag(Locale? locale) => locale?.toLanguageTag();

  static final _languageCodePattern = RegExp(r'^[a-zA-Z]{2,3}$');
  static final _scriptCodePattern = RegExp(r'^[a-zA-Z]{4}$');
  static final _countryCodePattern = RegExp(r'^([a-zA-Z]{2}|\d{3})$');
}
