import 'dart:convert';
import 'dart:io';

import '../lib/data/general_requirement_data.dart';
import '../lib/data/pre_diploma_requirement_data.dart';
import '../lib/data/foundation_requirement_data.dart';
import '../lib/data/diploma_requirement_data.dart';
import '../lib/data/bachelor_requirement_data.dart';

void main() {
  final programmes = [
    ...preDiplomaRequirementData,
    ...foundationRequirementData,
    ...diplomaRequirementData,
    ...bachelorRequirementData,
  ];

  final generalRequirements = {
    for (final requirement in generalRequirementData)
      requirement.id: requirement.toMap(),
  };

  final programmeRequirements = {
    for (final programme in programmes)
      programme.programmeCode: programme.toMap(),
  };

  if (generalRequirements.length != generalRequirementData.length ||
      programmeRequirements.length != programmes.length) {
    throw StateError('Duplicate document IDs detected.');
  }

  if (generalRequirements.length != 8 || programmeRequirements.length != 30) {
    throw StateError('Unexpected number of requirements.');
  }

  final data = {
    'general_requirements': generalRequirements,
    'programme_requirements': programmeRequirements,
  };

  final json = const JsonEncoder.withIndent('  ').convert(data);

  File('admin/requirements.json').writeAsStringSync(json);

  print('Export completed successfully.');
  print('General requirements: ${generalRequirements.length}');
  print('Programme requirements: ${programmeRequirements.length}');
}
