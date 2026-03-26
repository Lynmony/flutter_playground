import 'package:explore_feature/explore_feature.dart';
import 'package:get_it/get_it.dart';
import 'package:networking/networking.dart';
import 'package:settings_feature/settings_feature.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/package_info_settings_app_info_repository.dart';
import '../config/app_runtime_config.dart';
import '../config/legal_document_config.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl
    ..registerLazySingleton<AppRuntimeConfig>(AppRuntimeConfig.fromEnvironment)
    ..registerLazySingleton<LegalDocumentConfig>(
      LegalDocumentConfig.placeholder,
    )
    ..registerLazySingleton<AuthTokenProvider>(NoopAuthTokenProvider.new)
    ..registerLazySingleton<NetworkClient>(
      () => DioNetworkClient(
        config: NetworkClientConfig(
          enableLogs: sl<AppRuntimeConfig>().enableNetworkLogs,
          connectTimeout: sl<AppRuntimeConfig>().connectTimeout,
          receiveTimeout: sl<AppRuntimeConfig>().receiveTimeout,
          sendTimeout: sl<AppRuntimeConfig>().sendTimeout,
        ),
        tokenProvider: sl<AuthTokenProvider>(),
      ),
    )
    ..registerLazySingleton<ExploreApiConfig>(
      () => ExploreApiConfig(baseUrl: sl<AppRuntimeConfig>().apiBaseUrl),
    )
    ..registerLazySingleton<ExploreRemoteDataSource>(
      () => ExploreRemoteDataSource(
        networkClient: sl<NetworkClient>(),
        apiConfig: sl<ExploreApiConfig>(),
      ),
    )
    ..registerLazySingleton<ExploreRepository>(
      () => RemoteExploreRepository(
        remoteDataSource: sl<ExploreRemoteDataSource>(),
      ),
    )
    ..registerLazySingleton<SharedPreferencesAsync>(SharedPreferencesAsync.new)
    ..registerLazySingleton<SettingsRepository>(
      () => SharedPrefsSettingsRepository(
        preferences: sl<SharedPreferencesAsync>(),
      ),
    )
    ..registerLazySingleton<SettingsAppInfoRepository>(
      PackageInfoSettingsAppInfoRepository.new,
    )
    ..registerLazySingleton<SettingsLegalDocuments>(
      () => SettingsLegalDocuments(
        termsAndConditionsUrl: Uri.parse(
          sl<LegalDocumentConfig>().termsAndConditionsUrl,
        ),
        privacyPolicyUrl: Uri.parse(sl<LegalDocumentConfig>().privacyPolicyUrl),
      ),
    );
}
