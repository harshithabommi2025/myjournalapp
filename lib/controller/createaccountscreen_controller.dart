import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import '../view/createaccount_screen.dart';
import '../view/show_alert.dart';
import 'firebase_controller.dart';

class CreateAccountScreenController {
  final CreateAccountScreenState state;

  CreateAccountScreenController(this.state);

  Future<void> onPressedCreateAccount() async {
    FormState? currentState = state.formKey.currentState;
    if (currentState == null) return;
    if (!currentState.validate()) return;
    currentState.save();

    if (state.model.password != state.model.confirmedPassword) {
      showAlertMessage(
        context: state.context,
        message: 'Two passwords do not match',
      );
      return;
    }

    state.callSetState(() {
      state.model.inProgress = true;
    });

    try {
      await firebaseCreateUser(
        email: state.model.email,
        password: state.model.password,
      );

      if (state.mounted) {
        showAlertMessage(
          context: state.context,
          message: 'Account created successfully! Please <Back> to go to Home',
        );
      }
    } on FirebaseAuthException catch (e) {
      if (state.mounted) {
        showAlertMessage(
          context: state.context,
          message: 'Failed to create account: ${e.code} ${e.message ?? ''}',
        );
      }
    } catch (e) {
      if (state.mounted) {
        showAlertMessage(
          context: state.context,
          message: 'Failed to create account: $e',
        );
      }
    } finally {
      state.callSetState(() {
        state.model.inProgress = false;
      });
    }
  }

  void onChangedShowPassword(bool? value) {
    state.callSetState(() {
      state.model.showPassword = value ?? false;
    });
  }
}
