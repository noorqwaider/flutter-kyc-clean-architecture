import 'package:injectable/injectable.dart';
import 'package:login/fetchers/login/domain/use_case/login_use_case.dart';
import 'package:login/fetchers/login/presentation/bloc/user_event.dart';
import 'package:login/fetchers/login/presentation/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@injectable
@factoryMethod
class UserBloc extends Bloc<UserEvent, UserState> {
  final LoginUseCase _loginUseCase;

  UserBloc(this._loginUseCase) : super(UserInitialState()) {
    on<UserLogInEvent>(_onUserLogIn);
  }

  Future<void> _onUserLogIn(
      UserLogInEvent event, Emitter<UserState> emit) async {
    emit(UserLoadingState());
    try {
      final response = await _loginUseCase.executeUserLogin(
          email: event.email, password: event.password);
      if (response.success == true) {
        emit(UserSuccessState(response.message));
      } else {
        emit(UserFailureState(response.message));
      }
    } catch (e) {
      emit(UserFailureState(e.toString()));
    }
  }
}
