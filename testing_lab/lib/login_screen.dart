import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback? onSubmit;
  const LoginScreen({super.key, this.onSubmit});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  bool get _isValid => _formKey.currentState?.validate() ?? false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              TextFormField(
                key: const Key('emailField'),
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Email required';
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if (!emailRegex.hasMatch(v)) return 'Invalid email';
                  return null;
                },
              ),
              TextFormField(
                key: const Key('passwordField'),
                controller: _passController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (v) => (v == null || v.isEmpty) ? 'Password required' : null,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                key: const Key('submitButton'),
                onPressed: () {
                  if ((_formKey.currentState?.validate() ?? false)) {
                    widget.onSubmit?.call();
                  }
                  setState(() {}); // to update enabled/disabled visuals if needed
                },
                child: const Text('Submit'),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
