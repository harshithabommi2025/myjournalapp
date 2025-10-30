import 'package:firebase_auth/firebase_auth.dart';

User? currentUser;

Future<void> firebaseSignIn({
  required String email,
  required String password,
}) async {
  await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
}

Future<void> firebaseCreateUser({
  required String email,
  required String password,
}) async {
  await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );
}

Future<void> firebaseSignOut() async {
  await FirebaseAuth.instance.signOut();
}

// Future<void> firebaseSignOut({
//   required String email,
//   required String password,
// }) async {
//   await FirebaseAuth.instance.signOut();
// }
