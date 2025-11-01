import 'package:flutter/material.dart';

import '../controller/firebase_controller.dart' show currentUser;
import '../controller/homescreen_controller.dart';
import '../model/homescreen_model.dart';
import 'editjournal_screen.dart';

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
          child: ListTile(
            title: Text(
              entry.title.isEmpty ? 'Untitled' : entry.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4.0),
                Text(
                  entry.content.length > 100
                      ? '${entry.content.substring(0, 100)}...'
                      : entry.content,
                  style: const TextStyle(fontSize: 14),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4.0),
                Text(
                  '${entry.createdAt.day}/${entry.createdAt.month}/${entry.createdAt.year}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushNamed(
                context,
                EditJournalScreen.routeName,
                arguments: entry,
              );
            },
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

// // import 'package:apptemplate/controller/firebase_controller.dart';
// import 'package:flutter/material.dart';
// import '../controller/firebase_controller.dart';
// import '../controller/homescreen_controller.dart';
// import '../model/homescreen_model.dart';
// import '../view/editjournal_screen.dart';

// class HomeScreen extends StatefulWidget {
//   static const String routeName = '/homeScreen';

//   const HomeScreen({super.key});

//   @override
//   HomeScreenState createState() => HomeScreenState();
// }

// class HomeScreenState extends State<HomeScreen> {
//   late HomeScreenController controller;
//   late HomeScreenModel model;

//   @override
//   void initState() {
//     super.initState();
//     controller = HomeScreenController(this);
//     model = HomeScreenModel(currentUser!);
//     controller.loadJournalEntries();
//   }

//   void callSetState(fn) {
//     if (mounted) {
//       setState(fn);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     print(
//       'Building home screen. Loading: ${model.isLoading}, Entries: ${model.journalEntries.length}',
//     );
//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Home')),
//         body: bodyView(),
//         drawer: drawerview(),
//         floatingActionButton: FloatingActionButton(
//           onPressed: controller.onPressedCreateNewEntry,
//           child: const Icon(Icons.add),
//         ),
//       ),
//     );
//   }

//   Widget bodyView() {
//     if (model.isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (model.journalEntries.isEmpty) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.book, size: 64, color: Colors.grey),
//             SizedBox(height: 16),
//             Text(
//               'No journal entries yet',
//               style: TextStyle(fontSize: 18, color: Colors.grey),
//             ),
//             SizedBox(height: 8),
//             Text(
//               'Tap + to create your first entry',
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       itemCount: model.journalEntries.length,
//       itemBuilder: (context, index) {
//         final entry = model.journalEntries[index];
//         return Card(
//           margin: const EdgeInsets.symmetric(vertical: 8.0),
//           child: ListTile(
//             title: Text(
//               entry.title,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   entry.content.length > 100
//                       ? '${entry.content.substring(0, 100)}...'
//                       : entry.content,
//                   style: const TextStyle(fontSize: 14),
//                   maxLines: 3,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   '${entry.createdAt.day}/${entry.createdAt.month}/${entry.createdAt.year} ${entry.createdAt.hour}:${entry.createdAt.minute}',
//                   style: const TextStyle(fontSize: 12, color: Colors.grey),
//                 ),
//               ],
//             ),
//             onTap: () {
//               // Navigate to edit journal screen with the selected entry
//               Navigator.pushNamed(
//                 context,
//                 EditJournalScreen.routeName,
//                 arguments: entry,
//               );
//             },
//           ),
//         );
//       },
//     );
//   }

//   Widget drawerview() {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(color: Colors.blue),
//             accountName: Text('UID: ${model.user.uid}'),
//             accountEmail: Text(model.user.email ?? 'No Email'),
//             currentAccountPicture: CircleAvatar(
//               backgroundColor: Colors.white,
//               child: Icon(Icons.person, color: Colors.blue),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.logout),
//             title: const Text('Sign Out'),
//             onTap: controller.signOut,
//           ),
//         ],
//       ),
//     );
//   }
// }
