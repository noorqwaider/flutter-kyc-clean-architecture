abstract class PinState {}

class PinInitialState extends PinState {}

class PinLoadingState extends PinState {}

class PinSuccessState extends PinState {}

class PinFailureState extends PinState {
  final String message;

  PinFailureState(this.message);
}
