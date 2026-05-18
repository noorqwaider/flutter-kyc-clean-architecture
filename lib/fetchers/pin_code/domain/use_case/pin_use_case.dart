import 'package:injectable/injectable.dart';

@lazySingleton
class PinUseCase {
  execute({required String pin}) {
    if (pin.length < 4) {
      throw Exception('PIN must be at least 4 digits');
    }
  }
}
