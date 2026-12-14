import '../models/recommendation_result_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/programme_model.dart';
import '../widgets/customAppBar.dart';
import '../widgets/custom_background.dart';

class ProgrammeDetails extends StatelessWidget {
  final ProgrammeModel programme;
  final RecommendationResult? assessment;

  const ProgrammeDetails({
    super.key,
    required this.programme,
    this.assessment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(
        title: 'Programme Details',
      ),
      body: CustomBackground(
        isInputScreen: true,
        showBottomWave: true,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 37,
              right: 37,
              top: 12,
              bottom: 60,
            ),
            child: Column(
              children: [
                // Programme information
                buildProgrammeInformation(),

                const SizedBox(height: 19),

                // Entry requirements
                buildEntryRequirements(),
                const SizedBox(height: 19),
                if (programme.additionalRequirements
                    .any((r) => r.trim().isNotEmpty)) ...[
                  buildAdditionalRequirements(),
                  const SizedBox(height: 19),
                ],
                Text(
                    'Recommendations are based on academic eligibility. Admission is not guaranteed.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // PROGRAMME INFORMATION CARD
  Widget buildProgrammeInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Programme name and code
          Text.rich(
            TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 24,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: programme.programmeName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: ' (${programme.programmeCode})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // Faculty
          Text(
            programme.faculty,
            style: GoogleFonts.poppins(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),

          const Divider(
            height: 24,
            color: Color(0xFFD9D9D9),
          ),

          buildInformationRow(
            'Programme Code',
            programme.programmeCode,
          ),

          const Divider(
            height: 28,
            color: Color(0xFFD9D9D9),
          ),

          buildInformationRow(
            'Level',
            programme.level,
          ),

          const Divider(
            height: 28,
            color: Color(0xFFD9D9D9),
          ),

          buildInformationRow(
            'Duration',
            programme.duration,
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // PROGRAMME INFORMATION ROW
  Widget buildInformationRow(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.black,
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ENTRY REQUIREMENTS CARD
  Widget buildEntryRequirements() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Entry Requirements',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 18),
          ...programme.entryRequirements.map(
            (requirement) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check,
                    size: 17,
                    color: Colors.black,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      requirement,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAdditionalRequirements() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Additional Requirements',
              style: GoogleFonts.poppins(
                  fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          for (final requirement in programme.additionalRequirements
              .where((r) => r.trim().isNotEmpty))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('• $requirement',
                  style: GoogleFonts.poppins(fontSize: 13)),
            ),
        ],
      ),
    );
  }

  // REUSABLE CARD DECORATION
  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFFF4EDFC),
      borderRadius: BorderRadius.circular(20),
    );
  }
}
