import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/general_requirement_model.dart';
import '../models/programme_requirement_model.dart';

class ProgrammeRequirementRepository {
  final FirebaseFirestore _db;
  ProgrammeRequirementRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  Future<Map<String, GeneralRequirementModel>> getGeneralRequirements() async {
    final snapshot = await _db.collection('general_requirements').get();
    return {
      for (final doc in snapshot.docs)
        doc.id: GeneralRequirementModel.fromMap(doc.id, doc.data())
    };
  }

  Future<List<ProgrammeRequirement>> getProgrammeRequirements() async {
    final snapshot = await _db.collection('programme_requirements').get();
    return snapshot.docs
        .map((doc) => ProgrammeRequirement.fromMap(doc.id, doc.data()))
        .toList();
  }
}
