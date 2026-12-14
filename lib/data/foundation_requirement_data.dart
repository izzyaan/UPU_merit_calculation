import '../models/programme_requirement_model.dart';
import '../models/requirement_rule_model.dart';

// ==========================================
// SUBJECT GROUPS
// ==========================================

const List<String> _mathematicsSubjects = [
  'Matematik',
  'Matematik Tambahan',
];

const List<String> _engineeringSubjects = [
  'Matematik',
  'Matematik Tambahan',
  'Fizik',
  'Kimia',
];

const List<String> _scienceSubjects = [
  'Matematik Tambahan',
  'Fizik',
  'Kimia',
  'Biologi',
];

// ==========================================
// FOUNDATION PROGRAMME REQUIREMENTS
// ==========================================

const List<ProgrammeRequirement> foundationRequirementData = [
  // ==========================================
  // PI009 - ASASI KEJURUTERAAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'PI009',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'foundation_spm',
        rules: [
          // Accepted academic streams
          RequirementRuleModel(
            type: 'acceptedStream',
            qualification: 'SPM',
            acceptedValues: [
              'Sains',
              'Teknikal',
            ],
          ),

          // All four subjects must achieve B
          // or higher
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _engineeringSubjects,
            minGrade: 'B',
            minCount: 4,
          ),

          // At least one of the four subjects
          // must achieve A- or higher
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _engineeringSubjects,
            minGrade: 'A-',
            minCount: 1,
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'B',
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // PI020 - ASASI TESL
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'PI020',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'foundation_spm',
        rules: [
          // Accepted academic streams
          RequirementRuleModel(
            type: 'acceptedStream',
            qualification: 'SPM',
            acceptedValues: [
              'Sains',
              'Sastera',
            ],
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'A',
          ),

          // Three other subjects with A-
          // or higher, excluding English
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            excSubjects: [
              'Bahasa Inggeris',
            ],
            minGrade: 'A-',
            minCount: 3,
          ),

          // Mathematics OR Additional Mathematics
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _mathematicsSubjects,
            minGrade: 'C',
            minCount: 1,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // PI080 - ASASI SAINS
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'PI080',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'foundation_spm',
        rules: [
          // Accepted academic stream
          RequirementRuleModel(
            type: 'acceptedStream',
            qualification: 'SPM',
            acceptedValues: [
              'Sains',
            ],
          ),

          // All four subjects must achieve B
          // or higher
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _scienceSubjects,
            minGrade: 'B',
            minCount: 4,
          ),

          // At least one of the four subjects
          // must achieve A- or higher
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _scienceSubjects,
            minGrade: 'A-',
            minCount: 1,
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'B',
          ),
        ],
      ),
    },
  ),
];
