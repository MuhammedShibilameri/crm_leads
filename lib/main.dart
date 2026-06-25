import 'package:crm_leads/bloc/auth/bloc/auth_bloc.dart' show AuthBloc;
import 'package:crm_leads/model/lead_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import 'package:crm_leads/models/lead_model.dart';
// import 'package:crm_leads/bloc/auth/auth_bloc.dart';
import 'package:crm_leads/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(LeadModelAdapter());
  await Hive.openBox<LeadModel>('leads');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(),
      child: MaterialApp(
        title: 'CRM Leads',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1A3A8C),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}