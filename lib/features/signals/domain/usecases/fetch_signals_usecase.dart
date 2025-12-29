import 'package:trade_brain_app/features/signals/domain/entities/signal.dart';
import 'package:trade_brain_app/features/signals/domain/repositories/signals_repository.dart';

class FetchSignalsUseCase {
  final SignalsRepository repository;

  FetchSignalsUseCase({required this.repository});

  Future<List<Signal>> call() async {
    return await repository.getSignals();
  }
}
