import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myjournalapp/model/journalentry.dart';
import 'package:myjournalapp/view/editjournal_screen.dart';
import 'package:myjournalapp/view/home_screen.dart';
import 'firebase_options.dart';
import 'view/createaccount_screen.dart';
import 'view/start_dispatcher.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyJournalApp());
  runApp(const MyJournalApp());
}

class MyJournalApp extends StatelessWidget {
  const MyJournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: StartDispatcher.routeName,
      routes: {
        StartDispatcher.routeName: (context) => const StartDispatcher(),
        CreateAccountScreen.routeName: (context) => const CreateAccountScreen(),
        EditJournalScreen.routeName: (context) {
          Object? args = ModalRoute.of(context)?.settings.arguments;
          JournalEntry? entry = args is JournalEntry ? args : null;
          return EditJournalScreen(entry: entry);
        },
        HomeScreen.routeName: (context) => const HomeScreen(),
      },
    );
  }
}
