import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:login/services/dependenciesintgeration.config.dart';

GetIt locator = GetIt.instance;

@injectableInit
Future<void> setUpSingleton() async => locator.init();
