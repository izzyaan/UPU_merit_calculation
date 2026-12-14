import '../models/programme_model.dart';

const List<ProgrammeModel> sampleProgrammes = [
  ProgrammeModel(
    programmeCode: 'PI009',
    programmeName: 'Foundation in Engineering',
    faculty: 'College of Engineering',
    level: 'Foundation',
    duration: 'To be confirmed',
    entryRequirements: [],
  ),
  ProgrammeModel(
    programmeCode: 'CS110',
    programmeName: 'Diploma in Computer Science',
    faculty: 'Faculty of Computer and Mathematical Sciences',
    level: 'Diploma',
    duration: '2.5 years / 5 Semester',
    entryRequirements: [
      'Kepujian in 3 subjects include Bahasa Melayu',
      'Pass History',
      'Pass English',
      'Pass Physics / Additional Mathematics',
    ],
  ),
  ProgrammeModel(
    programmeCode: 'AS116',
    programmeName: 'Diploma in Food Technology',
    faculty: 'Faculty of Applied Sciences',
    level: 'Diploma',
    duration: 'To be confirmed',
    entryRequirements: [],
  ),
  ProgrammeModel(
    programmeCode: 'CS111',
    programmeName: 'Diploma in Statistics',
    faculty: 'Faculty of Computer and Mathematical Sciences',
    level: 'Diploma',
    duration: 'To be confirmed',
    entryRequirements: [],
  ),
];
