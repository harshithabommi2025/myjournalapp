import 'package:flutter/material.dart';

import '../controller/createaccountscreen_controller.dart';
import '../model/createaccountscreen_model.dart';

class CreateAccountScreen extends StatefulWidget {
  static const String routeName = '/createAccountScreen';
  const CreateAccountScreen({super.key});

  @override
  CreateAccountScreenState createState() => CreateAccountScreenState();
}

class CreateAccountScreenState extends State<CreateAccountScreen> {
  late final CreateAccountScreenModel model;
  late final CreateAccountScreenController controller;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    model = CreateAccountScreenModel();
    controller = CreateAccountScreenController(this);
  }

  void callSetState(VoidCallback fn) => setState(fn);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: model.inProgress
          ? const Center(child: CircularProgressIndicator())
          : showForm(),
    );
  }

  Widget showForm() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Email'),
              validator: model.emailValidator,
              onSaved: model.saveEmail,
              keyboardType: TextInputType.emailAddress,
              initialValue: model.email,
              autocorrect: false,
            ),
            // const SizedBox(height: 12.0),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: !model.showPassword,
              validator: model.passwordValidator,
              onSaved: model.savePassword,
              autocorrect: false,
            ),
            const SizedBox(height: 12.0),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Confirm Password'),
              obscureText: !model.showPassword,
              validator: model.passwordValidator,
              onSaved: model.saveConfirmedPassword,
            ),
            const SizedBox(height: 12.0),
            Row(
              children: [
                Checkbox(
                  value: model.showPassword,
                  onChanged: controller.onChangedShowPassword,
                ),
                const Text('Show Password'),
              ],
            ),
            const SizedBox(height: 12.0),
            ElevatedButton(
              onPressed: controller.onPressedCreateAccount,
              child: const Text('Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}
