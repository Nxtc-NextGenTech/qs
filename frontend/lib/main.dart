import 'package:bloc_boilerplate/core/di/di.dart';
import 'package:bloc_boilerplate/presentation/viewmodels/Auth/auth_bloc.dart';
import 'package:bloc_boilerplate/presentation/viewmodels/Chat/chat_bloc.dart';
import 'package:bloc_boilerplate/presentation/views/Splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

//TODO: Run the following command to generate the necessary files for dependency injection and bloc code generation:
//  flutter packages pub run build_runner watch --use-polling-watcher --delete-conflicting-outputs

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => getIt<AuthBloc>()),
        BlocProvider<ChatBloc>(create: (context) => getIt<ChatBloc>()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
