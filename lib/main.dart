import 'package:agent_app/common/button/button_cubit.dart';
import 'package:agent_app/features/auth/presentation/pages/login_page.dart';
import 'package:agent_app/features/notification/data/source/notification_api_service.dart';
import 'package:agent_app/features/splash/splash_page.dart';
import 'package:agent_app/firebase_options.dart';
import 'package:agent_app/service_locator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized(); 

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  setupServiceLocator();
   await NotificationService.initialize();
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ButtonCubit>(create: (_) => ButtonCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
              ),
        home: const SplashPage(),
      ),
    );
  }
}

