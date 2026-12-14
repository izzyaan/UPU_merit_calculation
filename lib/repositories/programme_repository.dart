import 'package:cloud_firestore/cloud_firestore.dart';

// Return raw documents until the existing programme model is confirmed.
class ProgrammeRepository {
  final FirebaseFirestore _db;
  ProgrammeRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  Future<Map<String, Map<String, dynamic>>> getProgrammes() async {
    final snapshot = await _db.collection('programmes').get();
    return {for (final doc in snapshot.docs) doc.id: doc.data()};
  }

  Future<Map<String, dynamic>?> getProgramme(String code) async {
    final doc = await _db.collection('programmes').doc(code).get();
    return doc.data();
  }
}
