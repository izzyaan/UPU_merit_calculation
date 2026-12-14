import '../models/programme_requirement_model.dart';
import '../models/requirement_rule_model.dart';

// ==========================================
// SUBJECT GROUPS
// ==========================================

const List<String> _mathematicsSubjects = [
  'Matematik',
  'Matematik Tambahan',
];

const List<String> _agrotechnologySubjects = [
  'Pertanian',
  'Fizik',
  'Kimia',
  'Biologi',
  'Sains',
  'Sains Tambahan',
  'Ekonomi',
  'Perniagaan',
  'Pengajian Keusahawanan',
  'Prinsip Perakaunan',
];

const List<String> _arabicSubjects = [
  'Bahasa Arab',
  'Bahasa Arab Tinggi',
  'Bahasa Arab Komunikasi',
  'Turath Bahasa Arab',
  'Al-Lughah Al-Arabiah Al-Mu’asirah',
  'Al-Adab Wa Al-Balaghah',
];

const List<String> _islamicStudiesSubjects = [
  'Pendidikan Islam',
  'Tasawwur Islam',
  'Pendidikan Al-Quran dan Al-Sunnah',
  'Pendidikan Syariah Islamiah',
  'Turath Al-Quran dan Al-Sunnah',
  'Turath Dirasat Islamiah',
  'Usul Al-Din',
  'Al-Syariah',
  'Manahij Al-‘Ulum Al-Islamiah',
];

// ==========================================
// PRE-DIPLOMA PROGRAMME REQUIREMENTS
// ==========================================

const List<ProgrammeRequirement> preDiplomaRequirementData = [
  // ==========================================
  // AS002 - PRA DIPLOMA SAINS
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AS002',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'pre_diploma_spm',
        rules: [
          // Accepted academic streams
          RequirementRuleModel(
            type: 'acceptedStream',
            qualification: 'SPM',
            acceptedValues: [
              'Sains',
              'Teknikal',
              'Sastera',
            ],
          ),

          // Mathematics OR Additional Mathematics
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _mathematicsSubjects,
            minGrade: 'C',
            minCount: 1,
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'E',
          ),

          // Science
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Sains'],
            minGrade: 'B',
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // AT001 - PRA DIPLOMA AGROTEKNOLOGI
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AT001',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'pre_diploma_spm',
        rules: [
          // Accepted academic streams
          RequirementRuleModel(
            type: 'acceptedStream',
            qualification: 'SPM',
            acceptedValues: [
              'Sains',
              'Teknikal',
              'Sastera',
            ],
          ),

          // Mathematics OR Additional Mathematics
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _mathematicsSubjects,
            minGrade: 'E',
            minCount: 1,
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'E',
          ),

          // At least one approved subject
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _agrotechnologySubjects,
            minGrade: 'E',
            minCount: 1,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // IC001 - PRA DIPLOMA PENGAJIAN ISLAM
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'IC001',
    qualifications: {
      'SPM': QualificationRequirement(
        generalRequirementId: 'pre_diploma_spm',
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

          // Mathematics OR Additional Mathematics
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _mathematicsSubjects,
            minGrade: 'E',
            minCount: 1,
          ),

          // English
          RequirementRuleModel(
            type: 'subjectGrade',
            qualification: 'SPM',
            subjects: ['Bahasa Inggeris'],
            minGrade: 'E',
          ),

          // At least one Arabic subject
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _arabicSubjects,
            minGrade: 'E',
            minCount: 1,
          ),

          // At least one Islamic Studies subject
          RequirementRuleModel(
            type: 'subjectGroup',
            qualification: 'SPM',
            subjects: _islamicStudiesSubjects,
            minGrade: 'E',
            minCount: 1,
          ),
          RequirementRuleModel(
            type: 'religiousEducationBackground',
            qualification: 'SPM',
            requiredValue: true,
          ),
        ],
      ),
    },
  ),
];
