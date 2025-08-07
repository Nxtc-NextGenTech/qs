import 'package:bloc_boilerplate/presentation/viewmodels/Auth/auth_bloc.dart';
import 'package:bloc_boilerplate/presentation/viewmodels/Chat/chat_bloc.dart';
import 'package:bloc_boilerplate/presentation/views/Auth/auth_screen.dart';
import 'package:bloc_boilerplate/presentation/views/Chat/chat_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ChatBloc>(context).add(ChatEvent.getUsers());
    BlocProvider.of<ChatBloc>(context).add(ChatEvent.connect());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,

            title: Text("Flutter Counter App"),
            actions: [
              IconButton(
                onPressed: () {
                  // BlocProvider.of<ChatBloc>(context).add(ChatEvent.getUsers());

                  BlocProvider.of<AuthBloc>(context).add(AuthEvent.logOut());
                },
                icon: Icon(Icons.logout),
              ),
            ],
          ),
          body: BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              if (state.loading!) {
                return Center(child: CircularProgressIndicator());
              }
              return ListView.separated(
                itemCount: state.users!.length,
                shrinkWrap: true,
                padding: const EdgeInsets.all(10),
                itemBuilder: (context, index) {
                  final user = state.users![index];
                  return ListTile(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (ctx) => ChatScreen(user: user),
                        ),
                      );
                    },
                    title: Text(
                      user.name!.substring(0, 1).toUpperCase() +
                          user.name!.substring(1),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      radius: 24,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    trailing: Icon(CupertinoIcons.forward),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider();
                },
              );
            },
          ),
        );
      },
      listener: (BuildContext context, AuthState state) {
        if (!state.loggedIn!) {
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (ctx) => AuthScreen()));
        }
      },
    );
  }
}
