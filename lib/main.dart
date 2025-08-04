import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:funix/cubit/auth_cubit.dart';
import 'package:funix/cubit/cart_cubit.dart';
import 'package:funix/screens/auth.dart';
import 'package:funix/screens/cart.dart';
import 'package:funix/screens/discover.dart';
import 'package:funix/screens/home.dart';
import 'package:funix/screens/nav.dart';
import 'package:funix/screens/notifications.dart';
import 'package:funix/services/auth_gate.dart';
import 'package:funix/services/auth_services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://vujlgveykwkoyfbmlaqi.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ1amxndmV5a3drb3lmYm1sYXFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTIwMTkxMzAsImV4cCI6MjA2NzU5NTEzMH0.o_TeGOnYUmdcrYMscYc-SqQaCWb4qDAFV2-8Jea7vM0',
  );
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthService())),
        BlocProvider(create: (_) => CartCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Funix',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      ),
      debugShowCheckedModeBanner: false,
      routes: {
        '/Intro': (context) => AuthScreen(),
        '/Home': (context) => Home(),
        '/Nav': (context) => Nav(),
        '/Discover': (context) => Discover(),
        '/Notifications': (context) => Notifications(),
        '/Cart': (context) => Cart(),
        '/Auth': (context) => AuthScreen(),
      },
      home: AuthGate(),
    );
  }
}
