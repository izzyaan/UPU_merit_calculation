import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/programme_model.dart';
import '../models/recommendation_result_model.dart';
import '../utils/page_transition.dart';
import '../widgets/customAppBar.dart';
import '../widgets/custom_background.dart';
import 'programme_details.dart';

class RecommendedProgrammes extends StatefulWidget {
  final List<ProgrammeModel> programmes;
  final Map<String, RecommendationResult> assessments;

  const RecommendedProgrammes({
    super.key,
    required this.programmes,
    this.assessments = const {},
  });

  @override
  State<RecommendedProgrammes> createState() => _RecommendedProgrammesState();
}

class _RecommendedProgrammesState extends State<RecommendedProgrammes> {
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  List<ProgrammeModel> get filteredProgrammes {
    final query = searchQuery.trim().toLowerCase();
    return widget.programmes
        .where((programme) =>
            programme.programmeName.toLowerCase().contains(query) ||
            programme.programmeCode.toLowerCase().contains(query) ||
            programme.faculty.toLowerCase().contains(query))
        .toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredProgrammes;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppbar(title: 'Recommended\nProgrammes'),
      body: CustomBackground(
        isInputScreen: true,
        showBottomWave: true,
        child: SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.only(left: 37, right: 37, top: 12, bottom: 45),
            child: Column(
              children: [
                buildSearchBar(),
                const SizedBox(height: 12),
                Text('${results.length} programmes',
                    style: GoogleFonts.poppins(fontSize: 12)),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      const SizedBox(height: 12),
                      if (results.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                              child: Text('No programmes found.',
                                  style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: const Color(0xFF693BA5)))),
                        ),
                      for (final programme in results) ...[
                        Card(
                          color: const Color(0xFFF4EDFC),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => PageTransition.navigate(
                              context,
                              ProgrammeDetails(
                                programme: programme,
                                assessment:
                                    widget.assessments[programme.programmeCode],
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(programme.programmeName,
                                      style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black)),
                                  Text('(${programme.programmeCode})',
                                      style: GoogleFonts.poppins(
                                          fontSize: 12, color: Colors.black)),
                                  Text(programme.faculty,
                                      style: GoogleFonts.poppins(
                                          fontSize: 12, color: Colors.black)),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text('Details',
                                          style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: Colors.black)),
                                      const Icon(Icons.arrow_forward,
                                          size: 13, color: Colors.black),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: SizedBox(
        height: 38,
        child: TextField(
          controller: searchController,
          onChanged: (value) => setState(() => searchQuery = value),
          style: GoogleFonts.poppins(fontSize: 13, color: Colors.black),
          decoration: InputDecoration(
            hintText: 'Search by Faculty or keyword',
            hintStyle: GoogleFonts.poppins(fontSize: 12, color: Colors.black),
            prefixIcon: const Icon(Icons.search, size: 19, color: Colors.black),
            prefixIconConstraints:
                const BoxConstraints(minWidth: 30, minHeight: 30),
            filled: true,
            fillColor: const Color(0xFFD9D9D9),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none),
          ),
        ),
      ),
    );
  }
}
