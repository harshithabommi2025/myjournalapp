import 'package:flutter/material.dart';
import '../controller/signinscreen_controller.dart';
import '../model/signinscreen_model.dart';

class SignInScreen extends StatefulWidget {
  static const String routeName = '/signInScreen';

  const SignInScreen({super.key});

  @override
  SignInScreenState createState() => SignInScreenState();
}

class SignInScreenState extends State<SignInScreen> {
  late SignInScreenModel model;
  late SigninscreenController controller;
  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    model = SignInScreenModel();
    controller = SigninscreenController(this);
  }

  void callSetState(fn) => setState(fn);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: model.inProgress
          ? const Center(child: CircularProgressIndicator())
          : signInForm(),
    );
  }

  Widget signInForm() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                validator: model.emailValidator,
                onSaved: model.saveEmail,
                keyboardType: TextInputType.emailAddress,
                initialValue: model.email,
                autocorrect: false,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                onSaved: model.savePassword,
                validator: model.passwordValidator,
                autocorrect: false,
                initialValue: model.password,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: controller.onPressedSignIn,
                child: const Text('Sign In'),
              ),

              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: controller.onPressedCreateAccount,
                child: const Text('No Account yet? Create a new account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
