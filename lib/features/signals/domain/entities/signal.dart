import 'package:equatable/equatable.dart';

class Signal extends Equatable {
  final String ticker;
  final String action;
  final int confidence;
  final double entryPrice;
  final double targetPrice;
  final double stopLoss;
  final String reasoning;
  final String sourceUrl;
  final DateTime createdAt;

  const Signal({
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
