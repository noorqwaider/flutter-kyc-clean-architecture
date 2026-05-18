// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:login/fetchers/login/data/data_source/user_remote_data_source.dart'
    as _i127;
import 'package:login/fetchers/login/data/repository/user_repository_implementation.dart'
    as _i435;
import 'package:login/fetchers/login/domain/repository/user_repository.dart'
    as _i166;
import 'package:login/fetchers/login/domain/use_case/login_use_case.dart'
    as _i180;
import 'package:login/fetchers/login/presentation/bloc/user_bloc.dart' as _i143;
import 'package:login/fetchers/pin_code/domain/use_case/pin_use_case.dart'
    as _i697;
import 'package:login/fetchers/pin_code/presentation/bloc/pin_bloc.dart'
    as _i344;
import 'package:login/fetchers/profile/domain/use_case/Get_user_profile_use_case.dart'
    as _i1028;
import 'package:login/fetchers/profile/domain/use_case/update_profile_use_case.dart'
    as _i864;
import 'package:login/fetchers/profile/presentation/bloc/profile_bloc.dart'
    as _i994;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i127.UserRemoteDataSource>(
        () => _i127.UserRemoteDataSource());
    gh.lazySingleton<_i697.PinUseCase>(() => _i697.PinUseCase());
    gh.lazySingleton<_i166.UserRepository>(() =>
        _i435.UserRepositoryImplementation(gh<_i127.UserRemoteDataSource>()));
    gh.factory<_i344.PinBloc>(() => _i344.PinBloc(gh<_i697.PinUseCase>()));
    gh.lazySingleton<_i1028.GetUserProfileUseCase>(
        () => _i1028.GetUserProfileUseCase(gh<_i166.UserRepository>()));
    gh.lazySingleton<_i864.UpdateProfileUseCase>(
        () => _i864.UpdateProfileUseCase(gh<_i166.UserRepository>()));
    gh.lazySingleton<_i180.LoginUseCase>(
        () => _i180.LoginUseCase(gh<_i166.UserRepository>()));
    gh.factory<_i994.ProfileBloc>(() => _i994.ProfileBloc(
          gh<_i1028.GetUserProfileUseCase>(),
          gh<_i864.UpdateProfileUseCase>(),
        ));
    gh.factory<_i143.UserBloc>(() => _i143.UserBloc(gh<_i180.LoginUseCase>()));
    return this;
  }
}
