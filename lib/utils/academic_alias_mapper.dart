import 'subject_alias_mapper.dart';

class AcademicAliasMapper {
  static String key(String s) => SubjectAliasMapper.normalize(s);
  static Set<String> equivalents(String value) {
    const groups = [
      ['uitm', 'Universiti Teknologi MARA'],
      ['other_ipt', 'Other Higher Education Institution'],
      ['kpm', 'MATRIKULASI_KPM'],
      ['science', 'Sains'],
      ['arts', 'Sastera', 'Arts and Humanities'],
      ['accountancy', 'Perakaunan', 'Accounting'],
      ['food_technology', 'Teknologi Makanan'],
      ['building_surveying', 'Ukur Bangunan'],
      ['computer_science', 'Sains Komputer'],
      ['mathematical_sciences', 'Sains Matematik'],
      ['statistics', 'Statistik'],
      ['actuarial_science', 'Sains Aktuari'],
      ['pharmacy', 'Farmasi'],
      ['electrical_engineering', 'Kejuruteraan Elektrik'],
      ['mechanical_engineering', 'Kejuruteraan Mekanikal'],
      ['halal_management', 'Halal'],
      ['business_studies', 'Pengajian Perniagaan'],
      ['information_technology', 'Teknologi Maklumat'],
      ['law', 'PI005'],
    ];
    final n = key(value);
    for (final g in groups) {
      final keys = g.map(key).toSet();
      if (keys.contains(n)) return keys;
    }
    return {n};
  }

  static bool matchesPreDiploma(
    String value,
    List<String> accepted,
  ) {
    const programmeGroups = {
      'science': ['AS007', 'AS008'],
      'science_stem_c_arts': ['AS002', 'AS003'],
      'commerce': ['BA002', 'BA003'],
      'agrotechnology': ['AT001', 'AT002'],
      'islamic_studies': ['IC001', 'IC002'],
    };

    final selected = key(value);

    final codes = programmeGroups.entries
        .where((entry) => key(entry.key) == selected)
        .expand((entry) => entry.value)
        .map(key)
        .toSet();

    return accepted.any(
      (a) => key(a) == selected || codes.contains(key(a)),
    );
  }

  static bool matches(String value, List<String> accepted) => accepted
      .any((a) => equivalents(value).intersection(equivalents(a)).isNotEmpty);
}
