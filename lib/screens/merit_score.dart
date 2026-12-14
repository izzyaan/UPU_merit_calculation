import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/customAppBar.dart';
import '../widgets/custom_background.dart';
import '../widgets/merit_score_indicator.dart';

class MeritScore extends StatelessWidget {
  final double? academicScore;
  final double? cocurricularScore;
  final int pendingCount;
  final String? unavailableReason;
  final bool isSpmBasedMerit;
  final int recommendationCount;
  final VoidCallback? onViewProgrammes;

  const MeritScore({
    super.key,
    required this.academicScore,
    required this.cocurricularScore,
    this.pendingCount = 0,
    this.unavailableReason,
    this.isSpmBasedMerit = false,
    required this.recommendationCount,
    this.onViewProgrammes,
  });

  double? get totalMerit =>
      academicScore == null ? null : academicScore! + (cocurricularScore ?? 0);

  bool get hasRecommendations => recommendationCount > 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(
        title: 'Your Merit Score',
      ),
      body: CustomBackground(
        isInputScreen: true,
        showBottomWave: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Column(
              children: [
                // Scrollable content
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F0FC),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFE0D8E8),
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Circular merit score
                          if (totalMerit != null)
                            MeritScoreIndicator(meritScore: totalMerit!)
                          else
                            Text(unavailableReason ?? 'Merit unavailable',
                                textAlign: TextAlign.center),

                          const SizedBox(height: 14),
                          // Score breakdown card
                          buildScoreBreakdown(),

                          const SizedBox(height: 16),

                          if (isSpmBasedMerit) ...[
                            buildSpmMeritNote(),
                            const SizedBox(height: 16),
                          ],

// Recommendation count card
                          buildRecommendationCard(),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Fixed recommendation button
                buildRecommendationButton(),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // SCORE BREAKDOWN CARD
  Widget buildScoreBreakdown() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Score Breakdown',
            style: GoogleFonts.poppins(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 14),
          buildScoreRow(
            cocurricularScore == null
                ? 'Academic score'
                : 'Academic score (90%)',
            academicScore,
          ),
          const Divider(
            height: 24,
            color: Color(0xFFDADADA),
          ),
          buildScoreRow(
            'Co-curricular (10%)',
            cocurricularScore,
          ),
          const Divider(
            height: 24,
            color: Color(0xFFDADADA),
          ),
          buildScoreRow(
            'Total Merit',
            totalMerit,
          ),
        ],
      ),
    );
  }

  // SCORE ROW
  Widget buildScoreRow(String label, double? score) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          score?.toStringAsFixed(2) ?? 'N/A',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // RECOMMENDATION COUNT CARD
  Widget buildRecommendationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/book.png',
            width: 45,
            height: 45,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 12),
          Container(
            height: 55,
            width: 1,
            color: const Color(0xFFDADADA),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                ),
                children: [
                  const TextSpan(
                    text: 'You have ',
                  ),
                  TextSpan(
                    text: '$recommendationCount',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: hasRecommendations
                          ? const Color(0xFF25C96B)
                          : const Color(0xFFFF4545),
                    ),
                  ),
                  TextSpan(
                    text: recommendationCount == 1
                        ? ' recommended programme.'
                        : ' recommended programmes.',
                  ),
                ],
              ),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  // RECOMMENDATION BUTTON
  Widget buildRecommendationButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: hasRecommendations ? onViewProgrammes : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF693BA5),
          disabledBackgroundColor: const Color(0xFFAD91D0),
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          'View Recommended Programmes',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // REUSABLE CARD DECORATION
  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFFFAF7FC),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 4,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  Widget buildSpmMeritNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEADDFD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: Color(0xFF693BA5),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Your estimated merit score is calculated '
              'based on your previous SPM results and '
              'co-curricular marks, not your Pre-Diploma '
              'results. This score is for reference only.',
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: const Color(0xFF503078),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
