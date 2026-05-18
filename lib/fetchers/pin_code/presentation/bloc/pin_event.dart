abstract class PinEvent {}

class SubmitPinEvent extends PinEvent {
  final String pin;
  SubmitPinEvent(this.pin);
}
