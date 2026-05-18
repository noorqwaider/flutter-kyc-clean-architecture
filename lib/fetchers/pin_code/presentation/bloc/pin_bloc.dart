import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:login/fetchers/pin_code/domain/use_case/pin_use_case.dart';
import 'package:login/fetchers/pin_code/presentation/bloc/pin_event.dart';
import 'package:login/fetchers/pin_code/presentation/bloc/pin_state.dart';

@injectable
@factoryMethod
class PinBloc extends Bloc<PinEvent, PinState> {
  final PinUseCase _pinUseCase;

  PinBloc(this._pinUseCase) : super(PinInitialState()) {
    on<SubmitPinEvent>(_submitPin);
  }

  Future<void> _submitPin(SubmitPinEvent event, Emitter<PinState> emit) async {
    emit(PinLoadingState());
    try {
      await _pinUseCase.execute(pin: event.pin);
      emit(PinSuccessState());
    } catch (e) {
      emit(PinFailureState(e.toString()));
    }
  }
}
