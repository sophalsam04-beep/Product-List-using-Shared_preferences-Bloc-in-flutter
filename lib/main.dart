import 'package:flutter/material.dart';
import 'package:self_learning1/bloc/product_bloc.dart';
import 'package:self_learning1/bloc/product_event.dart';
import 'package:self_learning1/bloc/product_model.dart';
import 'package:self_learning1/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:self_learning1/screen_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main(List<String> args) {
  runApp(BlocProvider(create: (context) => ProductBloc(), child: App()));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ScreenPage());
  }
}
