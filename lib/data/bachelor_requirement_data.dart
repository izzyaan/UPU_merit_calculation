import '../models/programme_requirement_model.dart';
import '../models/requirement_rule_model.dart';

// ==========================================
// REUSABLE REQUIREMENT RULES
// ==========================================

// Minimum CGPA
RequirementRuleModel _cgpa(
  String qualification,
  double value,
) {
  return RequirementRuleModel(
    type: 'minimumCGPA',
    qualification: qualification,
    minValue: value,
  );
}

// Minimum MUET band
RequirementRuleModel _muet(double band) {
  return RequirementRuleModel(
    type: 'minimumMUET',
    minValue: band,
  );
}

// Individual subject grade
RequirementRuleModel _subject(
  String qualification,
  String subject,
  String grade,
) {
  return RequirementRuleModel(
    type: 'subjectGrade',
    qualification: qualification,
    subjects: [subject],
    minGrade: grade,
  );
}

// Subject group requirements
RequirementRuleModel _group(
  String qualification,
  List<String> subjects,
  String grade, {
  int count = 1,
  List<String> excludedSubjects = const [],
}) {
  return RequirementRuleModel(
    type: 'subjectGroup',
    qualification: qualification,
    subjects: subjects,
    minGrade: grade,
    minCount: count,
    excSubjects: excludedSubjects,
  );
}

// Accepted institution
RequirementRuleModel _institution(
  String qualification,
  List<String> institutions,
) {
  return RequirementRuleModel(
    type: 'acceptedInstitution',
    qualification: qualification,
    acceptedValues: institutions,
  );
}

// Accepted academic field
RequirementRuleModel _field(
  String qualification,
  List<String> fields,
) {
  return RequirementRuleModel(
    type: 'acceptedField',
    qualification: qualification,
    acceptedValues: fields,
  );
}

// Accepted previous programme
RequirementRuleModel _previousProgramme(
  String qualification,
  List<String> programmes,
) {
  return RequirementRuleModel(
    type: 'acceptedProgramme',
    qualification: qualification,
    acceptedValues: programmes,
  );
}

// Accepted academic stream
RequirementRuleModel _stream(
  String qualification,
  List<String> streams,
) {
  return RequirementRuleModel(
    type: 'acceptedStream',
    qualification: qualification,
    acceptedValues: streams,
  );
}

// Minimum overall STAM grade
RequirementRuleModel _stamGrade(String grade) {
  return RequirementRuleModel(
    type: 'minimumSTAMGrade',
    qualification: 'STAM',
    minGrade: grade,
  );
}

// AND condition
RequirementRuleModel _allOf(
  List<RequirementRuleModel> rules,
) {
  return RequirementRuleModel(
    type: 'allOf',
    rules: rules,
  );
}

// OR condition
RequirementRuleModel _anyOf(
  List<RequirementRuleModel> rules,
) {
  return RequirementRuleModel(
    type: 'anyOf',
    rules: rules,
  );
}

// Link to general university requirements
QualificationRequirement _qualification({
  required String qualification,
  required double muet,
  required List<RequirementRuleModel> rules,
}) {
  return QualificationRequirement(
    generalRequirementId: 'bachelor_${qualification.toLowerCase()}',
    rules: [
      _muet(muet),
      ...rules,
    ],
  );
}

// ==========================================
// SHARED SUBJECTS
// ==========================================

const List<String> _mathematicsSubjects = [
  'Matematik',
  'Matematik Tambahan',
];

const List<String> _arabicSubjects = [
  'Bahasa Arab',
  'Bahasa Arab Tinggi',
  'Bahasa Arab Komunikasi',
  'Turath Bahasa Arab',
  'Al-Lughah Al-Arabiah Al-Mu’asirah',
  'Al-Adab Wa Al-Balaghah',
];

// ==========================================
// BACHELOR PROGRAMME REQUIREMENTS
// ==========================================

// Diploma pathway
RequirementRuleModel _diplomaPath({
  required String institution,
  required double cgpa,
  List<String> fields = const [],
  List<RequirementRuleModel> rules = const [],
}) {
  return _allOf([
    _institution('DIPLOMA', [institution]),
    _cgpa('DIPLOMA', cgpa),
    if (fields.isNotEmpty) _field('DIPLOMA', fields),
    ...rules,
  ]);
}

// Matriculation and Foundation pathway
QualificationRequirement _preUniversity({
  required String qualification,
  required double cgpa,
  required double muet,
  required List<String> institutions,
  List<RequirementRuleModel> rules = const [],
}) {
  return _qualification(
    qualification: qualification,
    muet: muet,
    rules: [
      _institution(qualification, institutions),
      _cgpa(qualification, cgpa),
      ...rules,
    ],
  );
}

// Minimum grade in an approved subject
// and other distinct subjects
RequirementRuleModel _approvedAndOtherSubjects({
  required String qualification,
  required List<String> approvedSubjects,
  required String approvedGrade,
  required String otherGrade,
  required int otherCount,
  List<String> otherSubjects = const [],
  List<String> excludedSubjects = const [],
}) {
  return _anyOf(
    approvedSubjects.map((subject) {
      return _allOf([
        _subject(
          qualification,
          subject,
          approvedGrade,
        ),
        _group(
          qualification,
          otherSubjects,
          otherGrade,
          count: otherCount,
          excludedSubjects: [
            ...excludedSubjects,
            subject,
          ],
        ),
      ]);
    }).toList(),
  );
}

// Standard Foundation institutions
const List<String> _foundationInstitutions = [
  'ASASI_UITM',
  'ASASI_SAINS_UM',
  'ASASIPINTAR_UKM',
];

// Foundation institutions including Social Science UM
const List<String> _extendedFoundationInstitutions = [
  ..._foundationInstitutions,
  'ASASI_SAINS_SOSIAL_UM',
];

const List<String> _matriculationInstitutions = [
  'MATRIKULASI_KPM',
];

const List<String> _accountancySubjects = [
  'Accounting',
  'Financial Accounting',
  'Management Accounting',
  'Prinsip Ekonomi',
  'Ekonomi',
  'Pengurusan Perniagaan',
  'Chemistry',
  'Physics',
  'Mathematics',
  'Biology',
  'Computer Science',
];

// ==========================================
// ADDITIONAL SHARED SUBJECTS AND FIELDS
// ==========================================

const List<String> _computerScienceSubjects = [
  'Fizik',
  'Kimia',
  'Sains Tambahan',
  'Sains',
  'Sains Komputer',
  'Grafik Komunikasi Teknikal',
  'Pengajian Kejuruteraan Awam',
  'Pengajian Kejuruteraan Mekanikal',
  'Pengajian Kejuruteraan Elektrik & Elektronik',
  'Lukisan Kejuruteraan',
  'Reka Bentuk Grafik',
  'Rekabentuk Teknologi',
  'Produksi Multimedia',
];

const List<String> _mathematicalScienceFields = [
  'Sains Kuantitatif',
  'Sains Matematik',
  'Statistik',
  'Sains Aktuari',
];

const List<String> _computerScienceDiplomaFields = [
  ..._mathematicalScienceFields,
  'Kejuruteraan Elektrik',
  'Kejuruteraan Elektronik',
  'Kejuruteraan Komputer',
];

const List<String> _stpmMathematicsSubjects = [
  'Mathematics M',
  'Mathematics T',
  'Further Mathematics',
];

// ==========================================
// ADDITIONAL REUSABLE RULES
// ==========================================

// Minimum SPM credits
RequirementRuleModel _spmCredits(int count) {
  return RequirementRuleModel(
    type: 'minimumCredits',
    qualification: 'SPM',
    minCount: count,
    minGrade: 'C',
  );
}

// SPM Mathematics and English requirements
RequirementRuleModel _spmMathEnglish({
  required String grade,
  bool allowAdditionalMath = true,
}) {
  return _allOf([
    _group(
      'SPM',
      allowAdditionalMath ? _mathematicsSubjects : ['Matematik'],
      grade,
    ),
    _subject('SPM', 'Bahasa Inggeris', grade),
  ]);
}

// CS250 SPM academic requirements
RequirementRuleModel _computerScienceSPM() {
  return _anyOf([
    _subject('SPM', 'Matematik Tambahan', 'C'),
    _allOf([
      _subject('SPM', 'Matematik', 'C'),
      _group(
        'SPM',
        _computerScienceSubjects,
        'C',
      ),
    ]),
  ]);
}

const List<String> _informationTechnologySubjects = [
  'Fizik',
  'Kimia',
  'Biologi',
  'Fundamental of Programming',
  'Programming and Development Tools',
  'Information and Communication Technology',
  'Sains Tambahan',
  'Sains',
  'Sains Komputer',
  'Grafik Komunikasi Teknikal',
  'Reka Cipta',
  'Pengajian Kejuruteraan Awam',
  'Pengajian Kejuruteraan Mekanikal',
  'Pengajian Kejuruteraan Elektrik & Elektronik',
  'Lukisan Kejuruteraan',
  'Reka Bentuk Grafik',
  'Produksi Multimedia',
];

const List<String> _engineeringPreUniversitySubjects = [
  'Mathematics',
  'Chemistry',
  'Engineering Chemistry',
  'Physics',
  'Engineering Physics',
  'Biology',
];

const List<String> _engineeringSTPMSubjects = [
  'Mathematics',
  'Further Mathematics T',
  'Physics',
  'Chemistry',
  'Biology',
];

const List<String> _halalDiplomaFields = [
  'Muamalat',
  'Syariah',
  'Pengajian Islam',
  'Halal',
  'Usuluddin',
  'Pendidikan Islam',
  'Bidang Berkaitan Halal',
];

// CS240 SPM requirements
RequirementRuleModel _informationTechnologySPM() {
  return _allOf([
    _subject('SPM', 'Matematik', 'C'),
    _group(
      'SPM',
      _informationTechnologySubjects,
      'C',
    ),
  ]);
}

// IC220 SPM requirements
RequirementRuleModel _halalSPM() {
  return _allOf([
    _subject('SPM', 'Matematik', 'E'),
    _subject('SPM', 'Bahasa Inggeris', 'E'),
    _group(
      'SPM',
      _arabicSubjects,
      'E',
    ),
  ]);
}

// PH260 SPM requirements
RequirementRuleModel _pharmacySPM() {
  return _allOf([
    _subject('SPM', 'Kimia', 'B'),
    _subject('SPM', 'Biologi', 'B'),
    _subject('SPM', 'Fizik', 'B'),
    _subject('SPM', 'Bahasa Inggeris', 'C'),
    _approvedAndOtherSubjects(
      qualification: 'SPM',
      approvedSubjects: _mathematicsSubjects,
      approvedGrade: 'B',
      otherGrade: 'B',
      otherCount: 1,
      excludedSubjects: [
        'Kimia',
        'Biologi',
        'Fizik',
      ],
    ),
  ]);
}

final List<ProgrammeRequirement> bachelorRequirementData = [
  // ==========================================
  // AC240 - BACHELOR OF ACCOUNTANCY
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AC240',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 3.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 3.00,
              fields: [
                'Perakaunan',
                'Sistem Maklumat Perakaunan',
              ],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 3.50,
              fields: [
                'Pengajian Perniagaan',
                'Pengurusan Perbankan',
                'Analisis Pelaburan',
              ],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 3.50,
              fields: [
                'Perakaunan',
                'Pengajian Perniagaan',
                'Pengurusan Perbankan',
                'Analisis Pelaburan',
                'Bidang Berkaitan Perakaunan',
              ],
              rules: [
                _subject('SPM', 'Matematik', 'C'),
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 3.0,
        rules: [
          _cgpa('STPM', 3.00),
          _approvedAndOtherSubjects(
            qualification: 'STPM',
            approvedSubjects: [
              'Perakaunan',
              'Ekonomi',
            ],
            approvedGrade: 'B',
            otherGrade: 'B',
            otherCount: 1,
            excludedSubjects: ['Pengajian Am'],
          ),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),

      // STAM
      'STAM': _qualification(
        qualification: 'STAM',
        muet: 3.0,
        rules: [
          _stamGrade('Jayyid Jiddan'),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 3.00,
        muet: 3.0,
        institutions: _matriculationInstitutions,
        rules: [
          _stream(
            'MATRICULATION',
            ['Perakaunan', 'Sains'],
          ),
          _group(
            'MATRICULATION',
            _accountancySubjects,
            'B',
            count: 2,
          ),
          _group(
            'MATRICULATION',
            _accountancySubjects,
            'C',
            count: 3,
          ),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 3.00,
        muet: 3.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _group(
            'FOUNDATION',
            _accountancySubjects,
            'B',
            count: 2,
          ),
          _group(
            'FOUNDATION',
            _accountancySubjects,
            'C',
            count: 3,
          ),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),
    },
  ),

  // ==========================================
  // AS266 - FOOD SCIENCE AND TECHNOLOGY
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AS266',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.00,
              fields: ['Teknologi Makanan'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Sains'],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.75,
              fields: [
                'Sains dan Teknologi Makanan',
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.00),
          _subject('STPM', 'Chemistry', 'B-'),
          _group(
            'STPM',
            [
              'Mathematics T',
              'Physics',
              'Biology',
            ],
            'B-',
          ),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.00,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _group(
            'MATRICULATION',
            ['Chemistry', 'Engineering Chemistry'],
            'B-',
          ),
          _group(
            'MATRICULATION',
            [
              'Mathematics',
              'Physics',
              'Engineering Physics',
              'Biology',
            ],
            'B-',
          ),
          _group(
            'MATRICULATION',
            [
              'Mathematics',
              'Physics',
              'Engineering Physics',
              'Biology',
            ],
            'C',
            count: 2,
          ),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.00,
        muet: 2.0,
        institutions: _foundationInstitutions,
        rules: [
          _group(
            'FOUNDATION',
            ['Chemistry', 'Engineering Chemistry'],
            'B-',
          ),
          _group(
            'FOUNDATION',
            [
              'Mathematics',
              'Physics',
              'Engineering Physics',
              'Biology',
            ],
            'B-',
          ),
          _group(
            'FOUNDATION',
            [
              'Mathematics',
              'Physics',
              'Engineering Physics',
              'Biology',
            ],
            'C',
            count: 2,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // AT242 - BACHELOR OF SCIENCE IN AGRONOMY
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'AT242',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Bidang Berkaitan Agronomi'],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.75,
              fields: ['Bidang Berkaitan Agronomi'],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.50),
          _group(
            'STPM',
            [
              'Mathematics T',
              'Further Mathematics T',
              'Mathematics S',
              'Biology',
              'Chemistry',
              'Physics',
              'Ekonomi',
            ],
            'B-',
            count: 2,
          ),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _subject('MATRICULATION', 'Biology', 'B-'),
          _group(
            'MATRICULATION',
            [
              'Mathematics',
              'Chemistry',
              'Engineering Chemistry',
              'Physics',
              'Engineering Physics',
            ],
            'B-',
          ),
          _group(
            'MATRICULATION',
            [
              'Mathematics',
              'Chemistry',
              'Engineering Chemistry',
              'Physics',
              'Engineering Physics',
            ],
            'C',
            count: 2,
          ),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _foundationInstitutions,
        rules: [
          _subject('FOUNDATION', 'Biology', 'B-'),
          _group(
            'FOUNDATION',
            [
              'Mathematics',
              'Chemistry',
              'Engineering Chemistry',
              'Physics',
              'Engineering Physics',
            ],
            'B-',
          ),
          _group(
            'FOUNDATION',
            [
              'Mathematics',
              'Chemistry',
              'Engineering Chemistry',
              'Physics',
              'Engineering Physics',
            ],
            'C',
            count: 2,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // BA272 - FINANCE
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'BA272',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 3.00,
              rules: [
                _spmCredits(5),
                _spmMathEnglish(grade: 'C'),
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.75),
          _group(
            'STPM',
            [],
            'C',
            count: 3,
          ),
          _subject('STPM', 'Pengajian Am', 'C'),
          _group(
            'SPM',
            [
              'Matematik',
              'Matematik Tambahan',
              'Matematik Kertas Julai',
            ],
            'C',
          ),
          _subject('SPM', 'Bahasa Inggeris', 'C'),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.75,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _group(
            'MATRICULATION',
            [],
            'C',
            count: 3,
          ),
          _spmMathEnglish(grade: 'C'),
        ],
      ),

      // Foundation
      'FOUNDATION': _qualification(
        qualification: 'FOUNDATION',
        muet: 2.0,
        rules: [
          _cgpa('FOUNDATION', 2.75),
          _anyOf([
            // Standard Foundation pathway
            _allOf([
              _institution(
                'FOUNDATION',
                _extendedFoundationInstitutions,
              ),
              _group(
                'FOUNDATION',
                [],
                'C',
                count: 3,
              ),
              _spmMathEnglish(grade: 'C'),
            ]),

            // UiTM Foundation in Law
            _allOf([
              _institution(
                'FOUNDATION',
                ['ASASI_UITM'],
              ),
              _previousProgramme(
                'FOUNDATION',
                ['PI005'],
              ),
            ]),
          ]),
        ],
      ),
    },
  ),

  // ==========================================
  // BE249 - BUILDING SURVEYING
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'BE249',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Ukur Bangunan'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.75,
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 3.00,
              fields: [
                'Alam Bina',
                'Sains dan Teknologi',
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.50),
          _group(
            'STPM',
            [],
            'C',
            count: 3,
          ),
          _subject('STPM', 'Pengajian Am', 'C'),
          _spmMathEnglish(
            grade: 'E',
            allowAdditionalMath: false,
          ),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _group(
            'MATRICULATION',
            [],
            'C',
            count: 3,
          ),
          _spmMathEnglish(
            grade: 'E',
            allowAdditionalMath: false,
          ),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _group(
            'FOUNDATION',
            [],
            'C',
            count: 3,
          ),
          _spmMathEnglish(
            grade: 'E',
            allowAdditionalMath: false,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // CS250 - COMPUTER SCIENCE
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS250',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Sains Komputer'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.75,
              fields: ['Sains dan Teknologi'],
              rules: [
                _computerScienceSPM(),
              ],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.50,
              fields: ['Pengkomputeran'],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.75,
              fields: _computerScienceDiplomaFields,
              rules: [
                _computerScienceSPM(),
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 3.00),
          _anyOf([
            // Science stream
            _allOf([
              _stream('STPM', ['Sains']),
              _subject(
                'STPM',
                'Mathematics',
                'B',
              ),
              _group(
                'STPM',
                [
                  'Physics',
                  'Chemistry',
                  'Information and Communications Technology',
                ],
                'B',
              ),
            ]),

            // Arts stream
            _allOf([
              _stream('STPM', ['Sastera']),
              _group(
                'STPM',
                [],
                'B',
                count: 2,
              ),
            ]),
          ]),
          _computerScienceSPM(),
        ],
      ),

      // STAM
      'STAM': _qualification(
        qualification: 'STAM',
        muet: 2.0,
        rules: [
          _group(
            'STAM',
            [],
            'Jayyid Jiddan',
            count: 2,
          ),
          _computerScienceSPM(),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 3.00,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _computerScienceSPM(),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 3.00,
        muet: 2.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _computerScienceSPM(),
        ],
      ),
    },
  ),

  // ==========================================
  // CS261 - STATISTICS DATA ANALYTICS
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS261',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.30,
              fields: [
                'Statistik',
                'Matematik',
                'Sains Aktuari',
              ],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Sains dan Teknologi'],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.75,
              fields: [
                'Sains Matematik',
                'Sains dan Teknologi',
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.50),
          _approvedAndOtherSubjects(
            qualification: 'STPM',
            approvedSubjects: _stpmMathematicsSubjects,
            approvedGrade: 'C+',
            otherGrade: 'C+',
            otherCount: 1,
            excludedSubjects: ['Pengajian Am'],
          ),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _subject(
            'MATRICULATION',
            'Mathematics',
            'C+',
          ),
          _group(
            'MATRICULATION',
            [],
            'C+',
            count: 2,
          ),
          _group(
            'MATRICULATION',
            [],
            'C',
            count: 3,
          ),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.50,
        muet: 2.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _subject(
            'FOUNDATION',
            'Mathematics',
            'C+',
          ),
          _group(
            'FOUNDATION',
            [],
            'C+',
            count: 2,
          ),
          _group(
            'FOUNDATION',
            [],
            'C',
            count: 3,
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // CS240 - INFORMATION TECHNOLOGY
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'CS240',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Sains Komputer'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.75,
              fields: [
                ..._mathematicalScienceFields,
                'Sains dan Teknologi',
                'Pengurusan dan Perniagaan',
              ],
              rules: [
                _subject('SPM', 'Matematik', 'C'),
              ],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.50,
              fields: ['Pengkomputeran'],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 2.75,
              fields: [
                'Sains dan Teknologi',
                'Pengurusan dan Perniagaan',
              ],
              rules: [
                _subject('SPM', 'Matematik', 'C'),
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 3.00),
          _group(
            'STPM',
            [],
            'B',
            count: 2,
          ),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),

      // STAM
      'STAM': _qualification(
        qualification: 'STAM',
        muet: 2.0,
        rules: [
          _group(
            'STAM',
            [],
            'Jayyid',
            count: 2,
          ),
          _subject('SPM', 'Matematik', 'C'),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.75,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _informationTechnologySPM(),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.75,
        muet: 2.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _informationTechnologySPM(),
        ],
      ),
    },
  ),

  // ==========================================
  // IC220 - HALAL INDUSTRY MANAGEMENT
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'IC220',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 3.00,
              fields: _halalDiplomaFields,
            ),
          ]),
          _halalSPM(),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.00),
          _approvedAndOtherSubjects(
            qualification: 'STPM',
            approvedSubjects: [
              'Syariah',
              'Bahasa Arab',
            ],
            approvedGrade: 'C',
            otherGrade: 'C',
            otherCount: 2,
            excludedSubjects: ['Pengajian Am'],
          ),
          _halalSPM(),
        ],
      ),

      // STAM
      'STAM': _qualification(
        qualification: 'STAM',
        muet: 2.0,
        rules: [
          _stamGrade('Jayyid'),
          _halalSPM(),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 2.00,
        muet: 2.0,
        institutions: _matriculationInstitutions,
        rules: [
          _group(
            'MATRICULATION',
            [],
            'C',
            count: 3,
          ),
          _halalSPM(),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 2.00,
        muet: 2.0,
        institutions: _extendedFoundationInstitutions,
        rules: [
          _group(
            'FOUNDATION',
            [],
            'C',
            count: 3,
          ),
          _halalSPM(),
        ],
      ),
    },
  ),

  // ==========================================
  // EE223 - ELECTRICAL ENGINEERING
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'EE223',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 2.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.50,
              fields: ['Kejuruteraan Elektrik'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 2.75,
              fields: [
                'Kejuruteraan',
                'Sains',
              ],
            ),
            _diplomaPath(
              institution: 'OTHER_IPT',
              cgpa: 3.00,
              fields: [
                'Kejuruteraan',
                'Sains',
              ],
              rules: [
                _subject(
                  'SPM',
                  'Bahasa Inggeris',
                  'E',
                ),
              ],
            ),
          ]),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 2.0,
        rules: [
          _cgpa('STPM', 2.75),
          _group(
            'STPM',
            _engineeringSTPMSubjects,
            'B-',
            count: 2,
            excludedSubjects: ['Pengajian Am'],
          ),
          _subject(
            'SPM',
            'Bahasa Inggeris',
            'E',
          ),
        ],
      ),

      // Matriculation
      'MATRICULATION': _qualification(
        qualification: 'MATRICULATION',
        muet: 2.0,
        rules: [
          _cgpa('MATRICULATION', 2.75),
          _group(
            'MATRICULATION',
            _engineeringPreUniversitySubjects,
            'B-',
            count: 2,
          ),
          _group(
            'MATRICULATION',
            _engineeringPreUniversitySubjects,
            'C',
            count: 3,
          ),
          _subject(
            'SPM',
            'Bahasa Inggeris',
            'E',
          ),
        ],
      ),

      // Foundation
      'FOUNDATION': _qualification(
        qualification: 'FOUNDATION',
        muet: 2.0,
        rules: [
          _cgpa('FOUNDATION', 2.75),
          _group(
            'FOUNDATION',
            _engineeringPreUniversitySubjects,
            'B-',
            count: 2,
          ),
          _group(
            'FOUNDATION',
            _engineeringPreUniversitySubjects,
            'C',
            count: 3,
          ),
          _subject(
            'SPM',
            'Bahasa Inggeris',
            'E',
          ),
        ],
      ),
    },
  ),

  // ==========================================
  // PH260 - PHARMACY
  // ==========================================

  ProgrammeRequirement(
    programmeCode: 'PH260',
    qualifications: {
      // Diploma
      'DIPLOMA': _qualification(
        qualification: 'DIPLOMA',
        muet: 3.0,
        rules: [
          _anyOf([
            _diplomaPath(
              institution: 'UITM',
              cgpa: 3.50,
              fields: ['Farmasi'],
            ),
            _diplomaPath(
              institution: 'UITM',
              cgpa: 3.75,
              fields: ['Sains'],
            ),
          ]),
          _pharmacySPM(),
        ],
      ),

      // STPM
      'STPM': _qualification(
        qualification: 'STPM',
        muet: 3.0,
        rules: [
          _cgpa('STPM', 3.00),
          _subject(
            'STPM',
            'Chemistry',
            'B',
          ),
          _pharmacySPM(),
        ],
      ),

      // Matriculation
      'MATRICULATION': _preUniversity(
        qualification: 'MATRICULATION',
        cgpa: 3.50,
        muet: 3.0,
        institutions: _matriculationInstitutions,
        rules: [
          _subject(
            'MATRICULATION',
            'Chemistry',
            'B',
          ),
          _pharmacySPM(),
        ],
      ),

      // Foundation
      'FOUNDATION': _preUniversity(
        qualification: 'FOUNDATION',
        cgpa: 3.50,
        muet: 3.0,
        institutions: _foundationInstitutions,
        rules: [
          _subject(
            'FOUNDATION',
            'Chemistry',
            'B',
          ),
          _pharmacySPM(),
        ],
      ),
    },
  ),
];
