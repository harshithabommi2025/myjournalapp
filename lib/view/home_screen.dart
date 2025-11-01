import 'package:flutter/material.dart';

import '../controller/firebase_controller.dart' show currentUser;
import '../controller/homescreen_controller.dart';
import '../model/homescreen_model.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/homeScreen';

  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  late HomeScreenController controller;
  late HomeScreenModel model;

  @override
  void initState() {
    super.initState();
    controller = HomeScreenController(this);
    model = HomeScreenModel(currentUser!);
    controller.loadJournalEntries();
  }

  void callSetState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: model.journalEntries == null
            ? const Center(child: CircularProgressIndicator())
            : bodyView(),
        drawer: drawerView(),
        floatingActionButton: FloatingActionButton(
          onPressed: controller.onPressedCreateNewEntry,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget bodyView() {
    if (model.journalEntries!.isEmpty) {
      return const Center(
        child: Text(
          'No journal entries found.',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: model.journalEntries!.length,
      itemBuilder: (context, index) {
        final entry = model.journalEntries![index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          elevation: 4.0,
          color: Theme.of(context).colorScheme.surface,
          child: ListTile(
            tileColor: Theme.of(context).colorScheme.onSecondary,
            title: Text(
              entry.title.isEmpty ? 'Untitled' : entry.title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4.0),
                Text(
                  entry.content.length > 100
                      ? '${entry.content.substring(0, 100)}...'
                      : entry.content,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4.0),
                Text(
                  'CREATED AT: ${entry.createdAt.toString().split('.')[0]}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            onTap: () => controller.onTapEntry(entry),
          ),
        );
      },
    );
  }

  Widget drawerView() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            accountName: Text('UID: ${model.user.uid}'),
            accountEmail: Text(model.user.email ?? 'No email'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Colors.blue),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: controller.signOut,
          ),
        ],
      ),
    );
  }
}
