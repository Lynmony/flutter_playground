import 'package:flutter/widgets.dart';

import 'src/app/bootstrap/app_bootstrap.dart';
import 'src/app/di/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const AppBootstrap());
}
