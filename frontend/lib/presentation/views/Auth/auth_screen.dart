import 'package:bloc_boilerplate/presentation/viewmodels/Auth/auth_bloc.dart';
import 'package:bloc_boilerplate/presentation/views/Home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum LoginType { login, signup }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  LoginType _loginType = LoginType.login;

  @override
  void dispose() {
    _mailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_loginType == LoginType.login) {
        BlocProvider.of<AuthBloc>(context).add(
          AuthEvent.login(
            email: _mailController.text,
            password: _passwordController.text,
          ),
        );
      } else {
        BlocProvider.of<AuthBloc>(context).add(
          AuthEvent.signUp(
            email: _mailController.text,
            password: _passwordController.text,
            name: _nameController.text.trim(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.loggedIn! && state.user != null) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (ctx) => MyHomePage()),
                );
              }

              if (state.error != null) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.error!)));
              }
            },
            builder: (context, state) {
              if (state.loading!) {
                return CircularProgressIndicator();
              }
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    spacing: 16,
                    children: [
                      const Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 24),

                      /// Login/Signup toggle
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<LoginType>(
                            value: LoginType.login,
                            groupValue: _loginType,
                            onChanged: (value) {
                              setState(() => _loginType = value!);
                            },
                          ),
                          const Text("Login"),
                          Radio<LoginType>(
                            value: LoginType.signup,
                            groupValue: _loginType,
                            onChanged: (value) {
                              setState(() => _loginType = value!);
                            },
                          ),
                          const Text("Sign Up"),
                        ],
                      ),

                      const SizedBox(height: 16),

                      /// Email Field
                      TextFormField(
                        controller: _mailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "E-Mail",
                          hintText: "user@mail.com",
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        validator: (val) {
                          final emailValid = RegExp(
                            r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                          ).hasMatch(val ?? '');
                          if (val == null || val.isEmpty) {
                            return 'Enter your email';
                          } else if (!emailValid) {
                            return 'Invalid email format';
                          }
                          return null;
                        },
                      ),

                      /// Password Field
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: "Password",
                          hintText: "********",
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                        validator: (val) {
                          if (val == null || val.length < 6) {
                            return 'Password should be 6 or more characters';
                          }
                          return null;
                        },
                      ),

                      /// name Field
                      if (_loginType == LoginType.signup)
                        TextFormField(
                          controller: _nameController,
                          obscureText: false,
                          keyboardType: TextInputType.name,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Name",
                            hintText: "John Doe",
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                          validator: (val) {
                            if (val == null || val.length < 3) {
                              return 'Enter Full name';
                            }
                            return null;
                          },
                        ),

                      const SizedBox(height: 24),

                      /// Submit Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _submit,
                          child: Text(
                            _loginType == LoginType.login ? "Login" : "Sign Up",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
