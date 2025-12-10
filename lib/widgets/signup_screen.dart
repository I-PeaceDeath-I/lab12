import 'package:flutter/material.dart';

import 'package:dio/dio.dart';
final dio = Dio();

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => SignUpPageState();
}
class SignUpPageState extends State<SignUpPage>{
  final _formKey = GlobalKey<FormState>();
  String _username= "";
  String _email= "";
  String _password= "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Builder(
              builder: (context){
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                      key: _formKey,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Center(child:SizedBox(height: MediaQuery.of(context).size.height/3,
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: Image.asset('lib/assets/flutter.jpg'),
                              ),
                            ),
                            ),
                            Text(
                              'Username',
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: TextFormField(
                                onChanged: (value) {
                                  setState(() {
                                    _username = value;
                                  });
                                },
                                validator: (value) =>
                                value!.isEmpty ? "Username is required" : null,
                              ),
                            ),

                            Text(
                              'Email',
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
                                'Password',
                                style: Theme.of(context).textTheme.displaySmall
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
                            Column(
                              children: [
                                SizedBox(
                                    width: double.infinity,
                                    child:  ElevatedButton(
                                      onPressed: () async {
                                        if (_formKey.currentState!.validate()) {
                                          final response = await dio.post(
                                            'https://lab12.requestcatcher.com/test',
                                            data: {
                                              'type': 'SignUp',
                                              'username':_username,
                                              'email': _email,
                                              'password': _password,
                                            },
                                            options: Options(
                                              contentType: Headers.jsonContentType, // application/json
                                            ),
                                          );
                                        }
                                      },
                                      child: const Text("Sign up",),
                                    )
                                ),
                              ],
                            ),
                            Center(
                              child: SizedBox(
                                width: double.infinity,
                                child:
                                OutlinedButton(
                                  onPressed: () => {
                                    Navigator.pop(context)
                                  },
                                  child: const Text("Back"),
                                ),
                              ),
                            ),

                          ]
                      )
                  ),
                );
              }
          ),
        )
    );
  }
}