import 'package:trade_brain_app/features/signals/data/datasources/signals_remote_datasource.dart';
import 'package:trade_brain_app/features/signals/data/mappers/signal_mapper.dart';
import 'package:trade_brain_app/features/signals/domain/entities/signal.dart';
import 'package:trade_brain_app/features/signals/domain/repositories/signals_repository.dart';

class SignalsRepositoryImpl implements SignalsRepository {
  final SignalsRemoteDataSource remoteDataSource;

  SignalsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Signal>> getSignals() async {
    try {
      final models = await remoteDataSource.getSignals();
      return models.map((model) => SignalMapper.toDomain(model)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
