import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_brain_app/core/theme/app_theme.dart';
import 'package:trade_brain_app/features/signals/presentation/bloc/signals_bloc.dart';
import 'package:trade_brain_app/features/signals/presentation/widgets/signal_card.dart';

class SignalsFeedScreen extends StatefulWidget {
  const SignalsFeedScreen({super.key});

  @override
  State<SignalsFeedScreen> createState() => _SignalsFeedScreenState();
}

class _SignalsFeedScreenState extends State<SignalsFeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Fetch signals on screen load
    context.read<SignalsBloc>().add(const FetchSignalsEvent());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trading Signals'),
        elevation: 0,
      ),
      body: BlocBuilder<SignalsBloc, SignalsState>(
        builder: (context, state) {
          // Loading State
          if (state is SignalsLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryAccent),
              ),
            );
          }

          // Error State
          if (state is SignalsError) {
            return _buildErrorState(context, state.message);
          }

          // Loaded State
          if (state is SignalsLoaded) {
            if (state.signals.isEmpty) {
              return _buildEmptyState();
            }

            return RefreshIndicator(
              color: AppTheme.primaryAccent,
              backgroundColor: AppTheme.darkCard,
              onRefresh: () async {
                context.read<SignalsBloc>().add(const RefreshSignalsEvent());
                // Wait for the new state
                await Future.delayed(const Duration(milliseconds: 500));
              },
              child: ListView.builder(
                controller: _scrollController,
                itemCount: state.signals.length,
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemBuilder: (context, index) {
                  return SignalCard(
                    signal: state.signals[index],
                    index: index,
                  );
                },
              ),
            );
          }

          // Initial State
          return _buildEmptyState();
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.trending_up,
            size: 64,
            color: AppTheme.textSecondary.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'No signals yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Pull down to refresh',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppTheme.sellColor.withOpacity(0.6),
          ),
          const SizedBox(height: 16),
          const Text(
            'Unable to fetch signals',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              context.read<SignalsBloc>().add(const FetchSignalsEvent());
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryAccent,
              foregroundColor: AppTheme.textPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
