import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/programme_model.dart';
import '../screens/programme_details.dart';

class ProgrammeCard extends StatelessWidget {
  final ProgrammeModel programme;

  const ProgrammeCard({
    super.key,
    required this.programme,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF4EDFC),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProgrammeDetails(
                programme: programme,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                programme.programmeName,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                '(${programme.programmeCode})',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),
              Text(
                programme.faculty,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Details',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      size: 13,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
