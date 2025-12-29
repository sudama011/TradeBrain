import 'package:trade_brain_app/features/signals/domain/entities/signal.dart';

abstract class SignalsRepository {
  Future<List<Signal>> getSignals();
}
