import 'package:trade_brain_app/features/signals/data/models/signal_model.dart';
import 'package:trade_brain_app/features/signals/domain/entities/signal.dart';

class SignalMapper {
  static Signal toDomain(SignalModel model) {
    return Signal(
      ticker: model.ticker,
      action: model.action,
      confidence: model.confidence,
      entryPrice: model.entryPrice,
      targetPrice: model.targetPrice,
      stopLoss: model.stopLoss,
      reasoning: model.reasoning,
      sourceUrl: model.sourceUrl,
      createdAt: model.createdAt,
    );
  }

  static SignalModel toModel(Signal entity) {
    return SignalModel(
      ticker: entity.ticker,
      action: entity.action,
      confidence: entity.confidence,
      entryPrice: entity.entryPrice,
      targetPrice: entity.targetPrice,
      stopLoss: entity.stopLoss,
      reasoning: entity.reasoning,
      sourceUrl: entity.sourceUrl,
      createdAt: entity.createdAt,
    );
  }
}
