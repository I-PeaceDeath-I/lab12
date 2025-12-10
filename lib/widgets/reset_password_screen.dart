import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

final dio = Dio();

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => ResetPasswordPageState();
}
class ResetPasswordPageState extends State<ResetPasswordPage> {

  final _formKey = GlobalKey<FormState>();
  String _email = "";
  String _password = "";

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

                    const SizedBox(height: 20),


                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            final response = await dio.post(
                              'https://lab12.requestcatcher.com/test',
                              data: {
                                'type': 'Reset password',
                                'email': _email,
                                'password': _password,
                              },
                              options: Options(
                                contentType: Headers.jsonContentType, // application/json
                              ),
                            );
                          }
                        },
                        child: const Text("Reset Password"),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Back"),
                      ),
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