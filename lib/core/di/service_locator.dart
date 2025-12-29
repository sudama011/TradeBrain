import 'package:dio/dio.dart';
import 'package:trade_brain_app/features/signals/data/datasources/signals_remote_datasource.dart';
import 'package:trade_brain_app/features/signals/data/repositories/signals_repository_impl.dart';
import 'package:trade_brain_app/features/signals/domain/repositories/signals_repository.dart';
import 'package:trade_brain_app/features/signals/domain/usecases/fetch_signals_usecase.dart';
import 'package:trade_brain_app/features/signals/presentation/bloc/signals_bloc.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() {
    return _instance;
  }

  ServiceLocator._internal();

  late Dio _dio;
  late SignalsRemoteDataSource _remoteDataSource;
  late SignalsRepository _repository;
  late FetchSignalsUseCase _fetchSignalsUseCase;
  late SignalsBloc _signalsBloc;

  void setup() {
    // Initialize Dio
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    // Data Sources
    _remoteDataSource = SignalsRemoteDataSourceImpl(dio: _dio);

    // Repositories
    _repository = SignalsRepositoryImpl(remoteDataSource: _remoteDataSource);

    // Use Cases
    _fetchSignalsUseCase = FetchSignalsUseCase(repository: _repository);

    // BLoC
    _signalsBloc = SignalsBloc(fetchSignalsUseCase: _fetchSignalsUseCase);
  }

  // Getters
  Dio get dio => _dio;
  SignalsRemoteDataSource get remoteDataSource => _remoteDataSource;
  SignalsRepository get repository => _repository;
  FetchSignalsUseCase get fetchSignalsUseCase => _fetchSignalsUseCase;
  SignalsBloc get signalsBloc => _signalsBloc;
}
