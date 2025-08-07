import 'dart:developer';

import 'package:bloc_boilerplate/presentation/viewmodels/Auth/auth_bloc.dart';
import 'package:bloc_boilerplate/presentation/views/Auth/auth_screen.dart';
import 'package:bloc_boilerplate/presentation/views/Home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<AuthBloc>(context).add(const AuthEvent.checkUser());
    });
    return BlocConsumer<AuthBloc, AuthState>(
      builder: (context, state) {
        log(state.toString());

        return Scaffold(
          body: Container(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Icon(FontAwesomeIcons.facebookMessenger, size: 40),
                Text(
                  "Chat with Friends",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, AuthState state) {
        log(state.loggedIn.toString());
        if (state.loggedIn!) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const MyHomePage()),
          );
        } else if (!state.loading!) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (ctx) => const AuthScreen()),
          );
        }
      },
    );
  }
}
