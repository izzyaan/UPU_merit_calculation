import '../data/subject_data.dart';

class SubjectAliasMapper {
  static String normalize(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  // SPM subject aliases
  static const Map<String, String> spmAliases = {
    'Malay Language': 'melayu',
    'Bahasa Melayu': 'melayu',
    'English': 'inggeris',
    'Bahasa Inggeris': 'inggeris',
    'Bahas Inggeris': 'inggeris',
    'History': 'sejarah',
    'Mathematics': 'matematik',
    'Additional Mathematics': 'matematik_tambahan',
    'Science': 'sains',
    'Additional Science': 'sains_tambahan',
    'Physics': 'fizik',
    'Chemistry': 'kimia',
    'Biology': 'biologi',
    'Computer Science': 'sains_komputer',
    'Principles of Accounting': 'prinsip_perakaunan',
    'Economics': 'ekonomi',
    'Business': 'perniagaan',
    'Geography': 'geografi',
    'Islamic Education': 'pendidikan_islam',
    'Moral Education': 'pendidikan_moral',
    'Arabic': 'arab',
    'Bahasa Arab': 'arab',
    'Bahasa Arab Tinggi': 'arab',
    'Agriculture': 'pertanian',
    'Visual Arts': 'seni_visual',
    'Technical Communication Graphics': 'grafik_teknikal',
    'Civil Engineering Studies': 'kejuruteraan_awam',
    'Mechanical Engineering Studies': 'kejuruteraan_mekanikal',
    'Electrical and Electronic Engineering Studies': 'kejuruteraan_elektrik',
    'Electrical Electronic Engineering Studies': 'kejuruteraan_elektrik',
    'Pengajian Kejuruteraan Elektrik & Elektronik': 'kejuruteraan_elektrik',
    'Engineering Drawing': 'lukisan_kejuruteraan',
    'Graphic Design': 'reka_grafik',
    'Design Technology': 'reka_teknologi',
    'Rekabentuk Teknologi': 'reka_teknologi',
    'Multimedia Production': 'produksi_multimedia',
    'Fundamentals of Sustainability': 'asas_kelestarian',
    'Invention': 'reka_cipta',
    'Home Science': 'sains_rumah_tangga',
    'Sports Science': 'sains_sukan',
    'Akuakultur & Haiwan Rekreasi': 'akuakultur',
    'Asuhan dan Pendidikan Awal Kanak-Kanak': 'asuhan_kanak_kanak',
    'Kesusasteraan Melayu': 'sastera_melayu',
    'Menservis Peralatan Penyejukan dan Penyamanan Udara': 'servis_penyejukan',
    'Pendidikan Al-Quran & Al-Sunnah': 'quran_sunnah',
    'Pendidikan Syariah Islamiah': 'syariah_islamiah',
    'Fundamental of Programming': 'asas_pengaturcaraan',
    'Fundamentals of Programming': 'asas_pengaturcaraan',
    'Programming and Development Tools': 'alatan_pengaturcaraan',
    'Programming & Development Tools': 'alatan_pengaturcaraan',
    'Information and Communication Technology': 'tmk',
    'Information and Communications Technology': 'tmk',
    'Teknologi Maklumat dan Komunikasi': 'tmk',
    'ICT': 'tmk',
    'Hortikultur Hiasan dan Landskap': 'hortikultur',
    'Rekabentuk Grafik': 'reka_grafik',
    'Pemasangan dan Kawalan Elektrik': 'kawalan_elektrik',
    'Lukisan Geometri dan Elektrik': 'geometri_elektrik',
    'Menservis Radio dan Televisyen': 'servis_radio_tv',
    'Lukisan Geometri dan Elektronik': 'geometri_elektronik',
    'Prinsip Elektrik dan Elektronik': 'prinsip_elektrik',
    'Aplikasi Elektrik dan Elektronik': 'aplikasi_elektrik',
  };

  // STPM, STAM, Foundation and Matriculation aliases
  static const Map<String, String> otherAliases = {
    'Bahasa Melayu': 'malay_language',
    'Bahasa Inggeris': 'english',
    'Bahas Inggeris': 'english',
    'Sejarah': 'history',
    'Matematik': 'mathematics',
    'Matematik Tambahan': 'additional_mathematics',
    'Pengajian Am': 'general_studies',
    'Matematik T': 'mathematics_t',
    'Matematik M': 'mathematics_m',
    'Matematik S': 'mathematics_s',
    'Matematik Lanjutan T': 'further_mathematics_t',
    'Kimia': 'chemistry',
    'Fizik': 'physics',
    'Biologi': 'biology',
    'Sains': 'science',
    'Sains Tambahan': 'additional_science',
    'Sains Komputer': 'computer_science',
    'Prinsip Perakaunan': 'principles_of_accounting',
    'Perakaunan': 'accounting',
    'Ekonomi': 'economics',
    'Perniagaan': 'business',
    'Pengajian Perniagaan': 'business_studies',
    'Geografi': 'geography',
    'Pendidikan Islam': 'islamic_education',
    'Pendidikan Moral': 'moral_education',
    'Bahasa Arab': 'arabic',
    'Pertanian': 'agriculture',
    'Pendidikan Seni Visual': 'visual_arts',
    'Grafik Komunikasi Teknikal': 'technical_communication_graphics',
    'Pengajian Kejuruteraan Awam': 'civil_engineering_studies',
    'Pengajian Kejuruteraan Mekanikal': 'mechanical_engineering_studies',
    'Pengajian Kejuruteraan Elektrik & Elektronik':
        'electrical_electronic_engineering_studies',
    'Lukisan Kejuruteraan': 'engineering_drawing',
    'Reka Bentuk Grafik': 'graphic_design',
    'Rekabentuk Teknologi': 'design_technology',
    'Produksi Multimedia': 'multimedia_production',
    'Information and Communication Technology': 'ict',
    'Information and Communications Technology': 'ict',
    'Teknologi Maklumat dan Komunikasi': 'ict',
    'General Studies': 'general_studies',
    'Mathematics T': 'mathematics_t',
    'Mathematics M': 'mathematics_m',
    'Mathematics S': 'mathematics_s',
    'Further Mathematics T': 'further_mathematics_t',
    'Business Studies': 'business_studies',
    'Arabic': 'arabic',
    'Quran Memorisation and Tajwid': 'quran_memorisation_tajwid',
    'Islamic Jurisprudence': 'fiqh',
    'Islamic Theology and Logic': 'tauhid_mantiq',
    'Quranic Exegesis and Sciences': 'tafsir',
    'Hadith and Methodology': 'hadith',
    'Arabic Grammar and Morphology': 'nahu_sarf',
    'Arabic Composition and Reading': 'insya_mutalaah',
    'Arabic Literature and Texts': 'adab_nusus',
    'Arabic Prosody and Rhyme': 'arudh_qafiyah',
    'Arabic Rhetoric': 'balaghah',
  };

  static String? resolve(String name, String qualification) {
    final q = qualification.trim().toUpperCase();

    final catalogue = switch (q) {
      'SPM' => SubjectData.spm,
      'STPM' => SubjectData.stpm,
      'STAM' => SubjectData.stam,
      'FOUNDATION' => SubjectData.foundation,
      'MATRICULATION' => SubjectData.matriculation,
      _ => <String, String>{},
    };

    final n = normalize(name);

    // Match subject key or display name
    for (final e in catalogue.entries) {
      if (normalize(e.key) == n || normalize(e.value) == n) {
        return e.key;
      }
    }

    // Select aliases based on qualification
    final aliases = q == 'SPM' ? spmAliases : otherAliases;

    // Match alternative subject names
    for (final e in aliases.entries) {
      if (normalize(e.key) == n && catalogue.containsKey(e.value)) {
        return e.value;
      }
    }

    return null;
  }
}
