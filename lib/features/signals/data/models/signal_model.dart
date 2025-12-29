import 'package:equatable/equatable.dart';

class SignalModel extends Equatable {
  final String ticker;
  final String action; // BUY, SELL, HOLD
  final int confidence;
  final double entryPrice;
  final double targetPrice;
  final double stopLoss;
  final String reasoning;
  final String sourceUrl;
  final DateTime createdAt;

  const SignalModel({
    required this.ticker,
    required this.action,
    required this.confidence,
    required this.entryPrice,
    required this.targetPrice,
    required this.stopLoss,
    required this.reasoning,
    required this.sourceUrl,
    required this.createdAt,
  });

  factory SignalModel.fromJson(Map<String, dynamic> json) {
    return SignalModel(
      ticker: json['ticker'] as String,
      action: json['action'] as String,
      confidence: json['confidence'] as int,
      entryPrice: (json['entry_price'] as num).toDouble(),
      targetPrice: (json['target_price'] as num).toDouble(),
      stopLoss: (json['stop_loss'] as num).toDouble(),
      reasoning: json['reasoning'] as String,
      sourceUrl: json['source_url'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ticker': ticker,
      'action': action,
      'confidence': confidence,
      'entry_price': entryPrice,
      'target_price': targetPrice,
      'stop_loss': stopLoss,
      'reasoning': reasoning,
      'source_url': sourceUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    ticker,
    action,
    confidence,
    entryPrice,
    targetPrice,
    stopLoss,
    reasoning,
    sourceUrl,
    createdAt,
  ];
}
