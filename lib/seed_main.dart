import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'utils/firestore_seeder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    await FirestoreSeeder().seedRequirements();
    debugPrint(
        'Successfully committed 8 general and 30 programme requirements.');
  } catch (error, stack) {
    debugPrint('Seeding failed: $error');
    debugPrintStack(stackTrace: stack);
  }
}
