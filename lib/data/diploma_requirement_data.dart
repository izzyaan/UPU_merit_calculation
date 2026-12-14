import '../models/programme_requirement_model.dart';
import '../models/requirement_rule_model.dart';

const List<String> _mathematicsSubjects = [
  'Matematik',
  'Matematik Tambahan',
];

const List<String> _scienceSubjects = [
  'Fizik',
  'Kimia',
  'Biologi',
  'Sains Tambahan',
  'Sains',
];

const List<String> _foodTechnologySubjects = [
  'Kimia',
  'Biologi',
  'Fizik',
  'Pemprosesan Makanan',
  'Sains',
  'Sains Tambahan',
  'Pertanian',
  'Sains Komputer',
  'Tanaman Makanan',
  'Katering dan Penyajian',
  'Akuakultur dan Haiwan Rekreasi',
];

const List<String> _plantationSubjects = [
  'Fizik',
  'Kimia',
  'Biologi',
  'Sains Tambahan',
  'Sains Pertanian',
  'Pertanian',
  'Pengajian Agroteknologi',
  'Tanaman Makanan',
  'Akuakultur dan Haiwan Rekreasi',
  'Landskap dan Nurseri',
  'Pengeluaran Tanaman',
  'Hortikultur Hiasan dan Lanskap',
  'Kejenteraan Ladang',
  'Pengurusan Ladang',
  'Asas Kelestarian',
  'Sains',
];

const List<String> _plantationCommerceSubjects = [
  'Biologi',
  'Fizik',
  'Kimia',
  'Sains Tambahan',
  'Sains Pertanian',
  'Pertanian',
  'Tanaman Makanan',
  'Akuakultur dan Haiwan Rekreasi',
  'Landskap dan Nurseri',
  'Pengajian Agroteknologi',
  'Asas Kelestarian',
  'Sains',
];

const List<String> _computerScienceSubjects = [
  'Matematik Tambahan',
  'Fizik',
  'Kimia',
  'Biologi',
  'Sains Tambahan',
  'Sains',
  'Fundamentals of Programming',
  'Programming & Development Tools',
  'Information and Communication Technology',
  'Sains Komputer',
  'Grafik Komunikasi Teknikal',
  'Reka Cipta',
  'Pengajian Kejuruteraan Awam',
  'Pengajian Kejuruteraan Mekanikal',
  'Pengajian Kejuruteraan Elektrik dan Elektronik',
  'Lukisan Kejuruteraan',
  'Rekabentuk Grafik',
  'Produksi Multimedia',
];

const List<String> _statisticsSubjects = [
  'Matematik Tambahan',
  'Fizik',
  'Kimia',
  'Biologi',
  'Sains Tambahan',
  'Sains',
  'Sains Komputer',
  'Pengajian Kejuruteraan Mekanikal',
  'Reka Cipta',
  'Pengajian Kejuruteraan Elektrik dan Elektronik',
  'Pengajian Kejuruteraan Awam',
  'Lukisan Kejuruteraan',
  'Ekonomi',
  'Pengajian Keusahawanan',
  'Perniagaan',
  'Prinsip Perakaunan',
];

const List<String> _nursingScienceSubjects = [
  'Sains',
  'Biologi',
  'Kimia',
  'Fizik',
  'Sains Gunaan',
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

const List<String> _engineeringSubjectsA = [
  'Asas Kelestarian',
  'Biologi',
  'Fizik',
  'Grafik Komunikasi Teknikal',
  'Kimia',
  'Lukisan Kejuruteraan',
  'Pengajian Kejuruteraan Awam',
  'Pengajian Kejuruteraan Elektrik dan Elektronik',
  'Pengajian Kejuruteraan Mekanikal',
  'Pertanian',
  'Reka Cipta',
  'Sains Komputer',
  'Sains Sukan',
  'Sains Tambahan',
  'Sains',
  'Teknologi Kejuruteraan',
  'Teknologi Maklumat',
  'Pemasangan & Kawalan Elektrik',
  'Lukisan Geometri & Elektrik',
  'Menservis Radio & Televisyen',
  'Lukisan Geometri & Elektronik',
  'Prinsip Elektrik & Elektronik',
  'Aplikasi Elektrik & Elektronik',
  'Information and Communication Technology',
  'Teknologi Elektrik',
  'Bahan Binaan',
  'Teknologi Binaan',
];

const List<String> _engineeringSubjectsB = [
  ..._engineeringSubjectsA,
  'Prinsip Perakaunan',
  'Ekonomi',
  'Perniagaan',
  'Pengajian Keusahawanan',
  'Geografi',
  'Pendidikan Seni Visual',
];

// ACCEPTED PRE-DIPLOMA PROGRAMMES
const List<String> _sciencePreDiploma = [
  'AS007',
  'AS008',
  'AS002',
  'AS003',
];

const List<String> _commercePreDiploma = [
  'BA002',
  'BA003',
];

const List<String> _agroPreDiploma = [
  'AT001',
  'AT002',
];

const List<String> _islamicPreDiploma = [
  'IC001',
  'IC002',
];

// ACADEMIC STREAMS
const List<String> _allStreams = [
  'Sains',
  'Teknikal',
  'Sastera',
];

const List<String> _scienceTechnicalStreams = [
  'Sains',
  'Teknikal',
];

// REUSABLE RULE FUNCTIONS
RequirementRuleModel _subject(
  String subject,
  String grade,
) {
  return RequirementRuleModel(
    type: 'subjectGrade',
    qualification: 'SPM',
    subjects: [subject],
    minGrade: grade,
  );
}

// Check a group of SPM subjects
RequirementRuleModel _group(
  List<String> subjects,
  String grade, {
  int count = 1,
  List<String> excludedSubjects = const [],
}) {
  return RequirementRuleModel(
    type: 'subjectGroup',
    qualification: 'SPM',
    subjects: subjects,
    minGrade: grade,
    minCount: count,
    excSubjects: excludedSubjects,
  );
}

// Check accepted academic streams
RequirementRuleModel _stream(
  List<String> streams,
) {
  return RequirementRuleModel(
    type: 'acceptedStream',
    qualification: 'SPM',
    acceptedValues: streams,
  );
}

// Check previous Pre-Diploma programme
RequirementRuleModel _previousProgramme(
  List<String> programmes,
) {
  return RequirementRuleModel(
    type: 'acceptedProgramme',
    qualification: 'PRE_DIPLOMA',
    acceptedValues: programmes,
  );
}

// Check Lulus Naik Taraf
const RequirementRuleModel _lntRule = RequirementRuleModel(
  type: 'requiresLNT',
  qualification: 'PRE_DIPLOMA',
  requiredValue: true,
);

// Check Pre-Diploma CGPA
RequirementRuleModel _cgpa(double value) {
  return RequirementRuleModel(
    type: 'minimumCGPA',
    qualification: 'PRE_DIPLOMA',
    minValue: value,
  );
}

// All nested rules must be satisfied
RequirementRuleModel _allOf(
  List<RequirementRuleModel> rules,
) {
  return RequirementRuleModel(
    type: 'allOf',
    rules: rules,
  );
}

// At least one nested rule must be satisfied
RequirementRuleModel _anyOf(
  List<RequirementRuleModel> rules,
) {
  return RequirementRuleModel(
    type: 'anyOf',
    rules: rules,
  );
}

// Build an SPM admission pathway
QualificationRequirement _spm({
  required List<RequirementRuleModel> rules,
  List<String> streams = _allStreams,
}) {
  return QualificationRequirement(
    generalRequirementId: 'diploma_spm',
    rules: [
      _stream(streams),
      ...rules,
    ],
  );
}

// Build a Pre-Diploma admission pathway
QualificationRequirement _preDiploma({
  required List<RequirementRuleModel> rules,
}) {
  return QualificationRequirement(
    rules: [
      _lntRule,
      ...rules,
    ],
  );
}

// ==========================================
// DISTINCT SUBJECT COMBINATIONS
// ==========================================

// Select one approved subject and ensure
// the other subjects do not reuse it.
RequirementRuleModel _approvedAndOtherSubjects({
  required List<String> approvedSubjects,
  required String approvedGrade,
  required String otherGrade,
  required int otherCount,
  List<String> excludedSubjects = const [],
  List<String> otherSubjects = const [],
}) {
  return _anyOf(
    approvedSubjects
        .where(
          (subject) => !excludedSubjects.contains(subject),
        )
        .map(
          (subject) => _allOf([
            _subject(subject, approvedGrade),
            _group(
              otherSubjects,
              otherGrade,
              count: otherCount,
              excludedSubjects: [
                ...excludedSubjects,
                subject,
              ],
            ),
          ]),
        )
        .toList(),
  );
}

// Nursing SPM requirements
List<RequirementRuleModel> _nursingRules() {
  return [
    _subject('Bahasa Inggeris', 'C'),
    _anyOf(
      _mathematicsSubjects.map((mathSubject) {
        return _allOf([
          _subject(mathSubject, 'C'),
          _approvedAndOtherSubjects(
            approvedSubjects: _nursingScienceSubjects,
            approvedGrade: 'C',
            otherGrade: 'C',
            otherCount: 1,
            excludedSubjects: [
              mathSubject,
              'Bahasa Inggeris',
            ],
          ),
        ]);
      }).toList(),
    ),
  ];
}

// ==========================================
// DIPLOMA PROGRAMME REQUIREMENTS
// ==========================================

final List<ProgrammeRequirement> diplomaRequirementData = [
  // ==========================================
  // 1. AC110 - DIPLOMA PERAKAUNAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AC110',
    qualifications: {
      'SPM': _spm(
        rules: [
          _group(_mathematicsSubjects, 'C'),
          _subject('Bahasa Inggeris', 'B'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_commercePreDiploma),
          _cgpa(3.50),
        ],
      ),
    },
  ),

  // ==========================================
  // 2. AS116 - DIPLOMA TEKNOLOGI MAKANAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AS116',
    qualifications: {
      'SPM': _spm(
        streams: _scienceTechnicalStreams,
        rules: [
          _group(_mathematicsSubjects, 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _group(_foodTechnologySubjects, 'C'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 3. AT120 - DIPLOMA PENGURUSAN INDUSTRI
  //             PERLADANGAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AT120',
    qualifications: {
      'SPM': _spm(
        rules: [
          _group(_mathematicsSubjects, 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _group(
            _plantationSubjects,
            'E',
            count: 2,
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _anyOf([
            // Science OR Agrotechnology
            _previousProgramme([
              ..._sciencePreDiploma,
              ..._agroPreDiploma,
            ]),

            // Commerce with additional SPM subject
            _allOf([
              _previousProgramme(
                _commercePreDiploma,
              ),
              _group(
                _plantationCommerceSubjects,
                'E',
              ),
            ]),
          ]),
        ],
      ),
    },
  ),

  // ==========================================
  // 4. BA111 - DIPLOMA PENGAJIAN PERNIAGAAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'BA111',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Bahasa Inggeris', 'C'),
          _group(_mathematicsSubjects, 'C'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_commercePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 5. BE119 - DIPLOMA UKUR BANGUNAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'BE119',
    qualifications: {
      'SPM': _spm(
        rules: [
          _group(_mathematicsSubjects, 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _group(_scienceSubjects, 'C'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
          _cgpa(2.50),
        ],
      ),
    },
  ),

  // ==========================================
  // 6. CS110 - DIPLOMA SAINS KOMPUTER
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS110',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Matematik', 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _approvedAndOtherSubjects(
            approvedSubjects: _computerScienceSubjects,
            approvedGrade: 'C',
            otherGrade: 'C',
            otherCount: 2,
            excludedSubjects: [
              'Matematik',
              'Bahasa Inggeris',
            ],
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 7. CS143 - DIPLOMA SAINS MATEMATIK
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS143',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Matematik', 'C'),
          _subject('Matematik Tambahan', 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _group(
            [],
            'C',
            excludedSubjects: [
              'Matematik',
              'Matematik Tambahan',
              'Bahasa Inggeris',
            ],
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 8. CS111 - DIPLOMA STATISTIK
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS111',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Matematik', 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _approvedAndOtherSubjects(
            approvedSubjects: _statisticsSubjects,
            approvedGrade: 'C',
            otherGrade: 'C',
            otherCount: 2,
            excludedSubjects: [
              'Matematik',
              'Bahasa Inggeris',
            ],
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 9. CS112 - DIPLOMA SAINS AKTUARI
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS112',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Matematik', 'C'),
          _subject('Matematik Tambahan', 'C'),
          _subject('Bahasa Inggeris', 'C'),
          _group(
            [],
            'C',
            excludedSubjects: [
              'Matematik',
              'Matematik Tambahan',
              'Bahasa Inggeris',
            ],
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
        ],
      ),
    },
  ),

  // ==========================================
  // 10. HS110 - DIPLOMA KEJURURAWATAN
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'HS110',
    qualifications: {
      'SPM': _spm(
        rules: _nursingRules(),
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
          _cgpa(3.00),

          // Additional SPM requirements
          ..._nursingRules(),
        ],
      ),
    },
  ),

  // ==========================================
  // 11. IC120 - DIPLOMA PENGURUSAN HALAL
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'IC120',
    qualifications: {
      'SPM': _spm(
        rules: [
          _subject('Bahasa Inggeris', 'C'),
          _group(_islamicStudiesSubjects, 'C'),
          _group(_arabicSubjects, 'E'),
          _group(_mathematicsSubjects, 'E'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _anyOf([
            // Pre-Diploma Islamic Studies
            _previousProgramme(_islamicPreDiploma),

            // Science OR Commerce with
            // additional SPM requirements
            _allOf([
              _previousProgramme([
                ..._sciencePreDiploma,
                ..._commercePreDiploma,
              ]),
              _group(_islamicStudiesSubjects, 'C'),
              _group(_arabicSubjects, 'E'),
            ]),
          ]),
        ],
      ),
    },
  ),

  // ==========================================
  // 12. PH110 - DIPLOMA FARMASI
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'PH110',
    qualifications: {
      'SPM': _spm(
        rules: [
          _group(_mathematicsSubjects, 'C+'),
          _subject('Kimia', 'C+'),
          _subject('Biologi', 'C+'),
          _subject('Bahasa Inggeris', 'B'),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
          _cgpa(3.30),
        ],
      ),
    },
  ),

  // ==========================================
  // 13. EM110 - DIPLOMA KEJURUTERAAN MEKANIKAL
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'EM110',
    qualifications: {
      'SPM': _spm(
        streams: _scienceTechnicalStreams,
        rules: [
          _subject('Matematik', 'C'),
          _subject('Bahasa Inggeris', 'D'),
          _subject('Matematik Tambahan', 'D'),
          _approvedAndOtherSubjects(
            approvedSubjects: _engineeringSubjectsA,
            approvedGrade: 'C',
            otherSubjects: _engineeringSubjectsB,
            otherGrade: 'D',
            otherCount: 2,
            excludedSubjects: [
              'Matematik',
              'Matematik Tambahan',
              'Bahasa Inggeris',
            ],
          ),
        ],
      ),
      'PRE_DIPLOMA': _preDiploma(
        rules: [
          _previousProgramme(_sciencePreDiploma),
          _cgpa(3.00),
        ],
      ),
    },
  ),
];
