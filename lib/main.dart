import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_brain_app/core/di/service_locator.dart';
import 'package:trade_brain_app/core/theme/app_theme.dart';
import 'package:trade_brain_app/features/signals/presentation/bloc/signals_bloc.dart';
import 'package:trade_brain_app/features/signals/presentation/screens/signals_feed_screen.dart';

void main() {
  // Initialize dependencies
  ServiceLocator().setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TradeBrain',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: BlocProvider<SignalsBloc>(
        create: (context) => ServiceLocator().signalsBloc,
        child: const SignalsFeedScreen(),
      ),
    );
  }
}
