import '../models/general_requirement_model.dart';
import '../models/requirement_rule_model.dart';

// Shared SPM academic requirements
const List<RequirementRuleModel> _basicSPMRules = [
  RequirementRuleModel(
    type: 'recognisedQualification',
    qualification: 'SPM',
    requiredValue: true,
  ),
  RequirementRuleModel(
    type: 'subjectGrade',
    qualification: 'SPM',
    subjects: ['Bahasa Melayu'],
    minGrade: 'C',
  ),
  RequirementRuleModel(
    type: 'conditionalSubjectGrade',
    qualification: 'SPM',
    subjects: ['Sejarah'],
    minGrade: 'E',
    minValue: 2013,
  ),
];

// Shared Bachelor academic requirements
const List<RequirementRuleModel> _basicBachelorRules = [
  ..._basicSPMRules,
  RequirementRuleModel(
    type: 'passedQualification',
    qualification: 'SPM',
    requiredValue: true,
  ),
  RequirementRuleModel(
    type: 'minimumMUET',
    minValue: 1.0,
  ),
];

// General university requirements
const List<GeneralRequirementModel> generalRequirementData = [
  // ==========================================
  // PRE-DIPLOMA - SPM
  // ==========================================

  GeneralRequirementModel(
    id: 'pre_diploma_spm',
    level: 'Pre-Diploma',
    qualification: 'SPM',
    rules: [
      ..._basicSPMRules,
      RequirementRuleModel(
        type: 'minimumCredits',
        qualification: 'SPM',
        minCount: 3,
        minGrade: 'C',
      ),
    ],
  ),

  // ==========================================
  // FOUNDATION - SPM
  // ==========================================

  GeneralRequirementModel(
    id: 'foundation_spm',
    level: 'Foundation',
    qualification: 'SPM',
    rules: [
      ..._basicSPMRules,
      RequirementRuleModel(
        type: 'minimumCredits',
        qualification: 'SPM',
        minCount: 5,
        minGrade: 'C',
      ),
      RequirementRuleModel(
        type: 'graduationYear',
        qualification: 'SPM',
        acceptedValues: ['currentYear'],
      ),
    ],
  ),

  // ==========================================
  // DIPLOMA - SPM
  // ==========================================

  GeneralRequirementModel(
    id: 'diploma_spm',
    level: 'Diploma',
    qualification: 'SPM',
    rules: [
      ..._basicSPMRules,
      RequirementRuleModel(
        type: 'minimumCredits',
        qualification: 'SPM',
        minCount: 3,
        minGrade: 'C',
      ),
    ],
  ),

  // ==========================================
  // BACHELOR - STPM
  // ==========================================

  GeneralRequirementModel(
    id: 'bachelor_stpm',
    level: 'Bachelor',
    qualification: 'STPM',
    rules: [
      ..._basicBachelorRules,
      RequirementRuleModel(
        type: 'minimumCGPA',
        qualification: 'STPM',
        minValue: 2.00,
      ),
      RequirementRuleModel(
        type: 'subjectGrade',
        qualification: 'STPM',
        subjects: ['Pengajian Am'],
        minGrade: 'C',
      ),
      RequirementRuleModel(
        type: 'subjectGroup',
        qualification: 'STPM',
        minGrade: 'C',
        minCount: 3,
      ),
    ],
  ),

  // ==========================================
  // BACHELOR - STAM
  // ==========================================

  GeneralRequirementModel(
    id: 'bachelor_stam',
    level: 'Bachelor',
    qualification: 'STAM',
    rules: [
      ..._basicBachelorRules,
      RequirementRuleModel(
        type: 'minimumSTAMGrade',
        qualification: 'STAM',
        minGrade: 'Jayyid',
      ),
    ],
  ),

  // ==========================================
  // BACHELOR - MATRICULATION
  // ==========================================

  GeneralRequirementModel(
    id: 'bachelor_matriculation',
    level: 'Bachelor',
    qualification: 'MATRICULATION',
    rules: [
      ..._basicBachelorRules,
      RequirementRuleModel(
        type: 'recognisedQualification',
        qualification: 'MATRICULATION',
        requiredValue: true,
      ),
      RequirementRuleModel(
        type: 'minimumCGPA',
        qualification: 'MATRICULATION',
        minValue: 2.00,
      ),
    ],
  ),

  // ==========================================
  // BACHELOR - FOUNDATION
  // ==========================================

  GeneralRequirementModel(
    id: 'bachelor_foundation',
    level: 'Bachelor',
    qualification: 'FOUNDATION',
    rules: [
      ..._basicBachelorRules,
      RequirementRuleModel(
        type: 'recognisedQualification',
        qualification: 'FOUNDATION',
        requiredValue: true,
      ),
      RequirementRuleModel(
        type: 'minimumCGPA',
        qualification: 'FOUNDATION',
        minValue: 2.00,
      ),
    ],
  ),

  // ==========================================
  // BACHELOR - DIPLOMA
  // ==========================================

  GeneralRequirementModel(
    id: 'bachelor_diploma',
    level: 'Bachelor',
    qualification: 'DIPLOMA',
    rules: [
      ..._basicBachelorRules,
      RequirementRuleModel(
        type: 'recognisedQualification',
        qualification: 'DIPLOMA',
        requiredValue: true,
      ),
      RequirementRuleModel(
        type: 'passedQualification',
        qualification: 'DIPLOMA',
        requiredValue: true,
      ),
    ],
  ),
];
