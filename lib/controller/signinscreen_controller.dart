// ignore_for_file: avoid_print
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../view/show_alert.dart';
import '../view/signin_screen.dart';
import 'firebase_controller.dart';

class SigninscreenController {
  final SignInScreenState state;

  SigninscreenController(this.state);

  Future<void> onPressedSignIn() async {
    FormState? currentState = state.formKey.currentState;
    if (currentState == null) return;
    if (!currentState.validate()) return;

    currentState.save();
    print('Email: + state.model.email}');
    print('Password: + state.model.password}');

    state.callSetState(() {
      state.model.inProgress = true;
    });

    try {
      await firebaseSignIn(
        email: state.model.email,
        password: state.model.password,
      );
      // authStatechangeed() ==> produces User? object in stream
    } on FirebaseAuthException {
      state.callSetState(() {
        state.model.inProgress = false;
      });
      var error =
          'Sign in failed: invalid credential The supplied auth credential is incorrect, malformed or has expired.';
      print('Sign in failed: $error');
      if (state.mounted) {
        showAlertMessage(context: state.context, message: error);
      }
    } catch (e) {
      print('Sign in failed: $e');
      if (state.mounted) {
        showAlertMessage(
          context: state.context,
          message: 'An unexpected error occured. Please try again: $e',
        );
      }
    }
  }

  void onPressedCreateAccount() {
    Navigator.pushNamed(state.context, '/createAccountScreen');
  }
}
