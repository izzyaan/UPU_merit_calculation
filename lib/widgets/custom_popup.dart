import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomPopup extends StatelessWidget {
  final String title;
  final String message;

  const CustomPopup({
    super.key,
    required this.title,
    required this.message,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
  }) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return CustomPopup(
          title: title,
          message: message,
        );
      },
    );
  }

  static Future<void> showValidationError(
    BuildContext context,
    String message,
  ) {
    return show(
      context,
      title: 'Incomplete Information',
      message: message,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFFF9F9F9),
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 24.0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Popup title and error icon
            Row(
              children: [
                const Icon(
                  Icons.cancel,
                  color: Color(0xFFFF4525),
                  size: 24.0,
                ),
                const SizedBox(width: 7.0),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF303030),
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22.0),

            // Popup message
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
              ),
              child: Text(
                message,
                style: GoogleFonts.poppins(
                  color: const Color(0xFF303030),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            const SizedBox(height: 18.0),

            // OK button
            SizedBox(
              width: 80.0,
              height: 34.0,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF303030),
                  padding: EdgeInsets.zero,
                  side: const BorderSide(
                    color: Color(0xFF303030),
                    width: 1.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                ),
                child: Text(
                  'OK',
                  style: GoogleFonts.poppins(
                    fontSize: 12.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
