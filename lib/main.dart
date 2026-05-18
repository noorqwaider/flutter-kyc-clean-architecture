import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/fetchers/login/presentation/bloc/user_bloc.dart';
import 'package:login/fetchers/login/presentation/screen/login.dart';
import 'package:login/services/dependenciesintgeration.dart';

void main() async {
  await setUpSingleton();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<UserBloc>(create: (context) => locator<UserBloc>())
        ],
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginScreen(),
        ));
  }
}
