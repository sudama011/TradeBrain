import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_brain_app/features/signals/domain/entities/signal.dart';
import 'package:trade_brain_app/features/signals/domain/usecases/fetch_signals_usecase.dart';

// Events
abstract class SignalsEvent extends Equatable {
  const SignalsEvent();

  @override
  List<Object?> get props => [];
}

class FetchSignalsEvent extends SignalsEvent {
  const FetchSignalsEvent();
}

class RefreshSignalsEvent extends SignalsEvent {
  const RefreshSignalsEvent();
}

// States
abstract class SignalsState extends Equatable {
  const SignalsState();

  @override
  List<Object?> get props => [];
}

class SignalsInitial extends SignalsState {
  const SignalsInitial();
}

class SignalsLoading extends SignalsState {
  const SignalsLoading();
}

class SignalsLoaded extends SignalsState {
  final List<Signal> signals;

  const SignalsLoaded({required this.signals});

  @override
  List<Object?> get props => [signals];
}

class SignalsError extends SignalsState {
  final String message;

  const SignalsError({required this.message});

  @override
  List<Object?> get props => [message];
}

// Bloc
class SignalsBloc extends Bloc<SignalsEvent, SignalsState> {
  final FetchSignalsUseCase fetchSignalsUseCase;

  SignalsBloc({required this.fetchSignalsUseCase}) : super(const SignalsInitial()) {
    on<FetchSignalsEvent>(_onFetchSignals);
    on<RefreshSignalsEvent>(_onRefreshSignals);
  }

  Future<void> _onFetchSignals(
    FetchSignalsEvent event,
    Emitter<SignalsState> emit,
  ) async {
    emit(const SignalsLoading());
    try {
      final signals = await fetchSignalsUseCase();
      emit(SignalsLoaded(signals: signals));
    } catch (e) {
      emit(SignalsError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onRefreshSignals(
    RefreshSignalsEvent event,
    Emitter<SignalsState> emit,
  ) async {
    try {
      final signals = await fetchSignalsUseCase();
      emit(SignalsLoaded(signals: signals));
    } catch (e) {
      emit(SignalsError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }
}
