import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/portfolio_app.dart';
import 'firebase_options.dart';
import 'bloc/portfolio_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(
    BlocProvider(
      create: (context) => PortfolioBloc()..add(LoadPortfolio()),
      child: const PortfolioApp(),
    ),
  );
}
