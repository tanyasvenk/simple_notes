import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'notes_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    name: "simple-notes-app",
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final userCredential = await FirebaseAuth.instance.signInAnonymously();
  final user = userCredential.user;

  runApp(NotesApp(user: user!));
}

class NotesApp extends StatelessWidget {
  final User user;
  const NotesApp({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase Notes',
      theme: ThemeData(useMaterial3: true),
      home: NotesPage(user: user),
    );
  }
}
