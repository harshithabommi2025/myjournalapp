// import 'package:apptemplate/controller/firebase_controller.dart';
import 'package:flutter/material.dart';
import '../controller/firebase_controller.dart';
import '../controller/homescreen_controller.dart';
import '../model/homescreen_model.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/homeScreen';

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
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: Center(
          child: Text(
            'Home of ${model.user.email}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        drawer: drawerview(),
        floatingActionButton: FloatingActionButton(
          onPressed: controller.onPressedCreateNewEntry,
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget drawerview() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            accountName: Text('UID: ${model.user.uid}'),
            accountEmail: Text(model.user.email ?? 'No Email'),
            currentAccountPicture: CircleAvatar(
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
