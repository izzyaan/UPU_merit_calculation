import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/general_requirement_data.dart';
import '../data/pre_diploma_requirement_data.dart';
import '../data/foundation_requirement_data.dart';
import '../data/diploma_requirement_data.dart';
import '../data/bachelor_requirement_data.dart';
import '../models/programme_requirement_model.dart';

class FirestoreSeeder {
  final FirebaseFirestore _db;
  FirestoreSeeder({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  Future<void> seedRequirements({bool overwrite = false}) async {
    final programmes = <ProgrammeRequirement>[
      ...preDiplomaRequirementData,
      ...foundationRequirementData,
      ...diplomaRequirementData,
      ...bachelorRequirementData,
    ];
    final ids = generalRequirementData.map((r) => r.id).toSet();
    if (ids.length != 8 ||
        generalRequirementData.length != 8 ||
        programmes.length != 30 ||
        programmes.map((p) => p.programmeCode).toSet().length != 30) {
      throw StateError('Unexpected requirement count or duplicate ID.');
    }
    for (final p in programmes) {
      for (final q in p.qualifications.values) {
        final id = q.generalRequirementId;
        if (id != null && !ids.contains(id)) {
          throw StateError('Missing general requirement: $id');
        }
      }
    }
    final documents =
        <DocumentReference<Map<String, dynamic>>, Map<String, dynamic>>{
      for (final r in generalRequirementData)
        _db.collection('general_requirements').doc(r.id): r.toMap(),
      for (final p in programmes)
        _db.collection('programme_requirements').doc(p.programmeCode):
            p.toMap(),
    };
    // Read all documents before writing. Abort on existing data by default.
    await _db.runTransaction<void>((transaction) async {
      if (!overwrite) {
        for (final ref in documents.keys) {
          final existing = await transaction.get(ref);
          if (existing.exists) {
            throw StateError('Document already exists: ${ref.path}');
          }
        }
      }
      for (final entry in documents.entries) {
        transaction.set(entry.key, entry.value);
      }
    });
  }
}
