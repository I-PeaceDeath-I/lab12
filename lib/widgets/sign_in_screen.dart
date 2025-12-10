import 'package:flutter/material.dart';
import 'package:lab12/widgets/reset_password_screen.dart';
import 'package:lab12/widgets/signup_screen.dart';
import 'package:dio/dio.dart';

final dio = Dio();

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => SignInPageState();
}
class SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  String _email ="";
  String _password ="";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Center(
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height / 3,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset('lib/assets/flutter.jpg'),
                        ),
                      ),
                    ),
                    Text(
                      'Email:',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: TextFormField(
                        onChanged: (value) {
                          setState(() {
                            _email = value;
                          });
                        },
                        validator: (value) =>
                        value!.isEmpty ? "Email is required" : null,
                      ),
                    ),
                    Text(
                      'Password:',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: TextFormField(
                        obscureText: true,
                        onChanged: (value) {
                          setState(() {
                            _password = value;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 7) {
                            return "Password must be at least 7 characters";
                          }
                          return null;
                        },
                      ),
                    ),
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpPage(),
                              ),
                            );
                          },
                          child: const Text("Sign up"),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                            width: MediaQuery.of(context).size.width / 2.22,
                            child:  ElevatedButton(
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  final response = await dio.post(
                                    'https://lab12.requestcatcher.com/test',
                                    data: {
                                      'type': 'SignIn',
                                      'email': _email,
                                      'password': _password,
                                    },
                                    options: Options(
                                      contentType: Headers.jsonContentType, // application/json
                                    ),
                                  );
                                }
                              },
                              child: const Text("Login",),
                            )
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width / 2.22,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResetPasswordPage(),
                                ),
                              );
                            },
                            child: const Text("Reset password"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}