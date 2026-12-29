import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ScanPage extends StatelessWidget {
  const ScanPage({
    super.key,
    required this.codeController,
    required this.onSubmitCode,
    required this.onClose,
  });

  final TextEditingController codeController;
  final ValueChanged<String> onSubmitCode;
  final VoidCallback onClose;

  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);
  static const Color greenTint = Color(0xFFE4EDE2);
  static const Color amberTint = Color(0xFFF6E8D8);
  static const Color amberDeep = Color(0xFF8A4E15);
  static const Color border = Color(0xFFD5DFD0);
  static const Color ink = Color(0xFF213D2D);
  static const Color muted = Color(0xFF657467);
  static const Color white = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    key: const ValueKey('scan_back_button'),
                    onPressed: onClose,
                    icon: const Icon(Icons.arrow_back_rounded, color: ink),
                    style: IconButton.styleFrom(
                      backgroundColor: white,
                      shape: const CircleBorder(
                        side: BorderSide(color: border),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Scan QR',
                      style: GoogleFonts.aleo(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 128,
                        height: 128,
                        decoration: BoxDecoration(
                          color: white,
                          shape: BoxShape.circle,
                          border: Border.all(color: greenTint, width: 8),
                          boxShadow: [
                            BoxShadow(
                              color: green.withValues(alpha: 0.14),
                              blurRadius: 28,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.qr_code_scanner_rounded,
                          size: 52,
                          color: green,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Scan a sighting QR',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.aleo(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 310),
                        child: Text(
                          'Point your camera at a trail marker or guide QR code to log a sighting.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.karla(
                            fontSize: 14,
                            color: muted,
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: amberTint,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.camera_alt_rounded,
                              size: 15,
                              color: amberDeep,
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Camera scanning is coming soon',
                                style: GoogleFonts.karla(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: amberDeep,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 320),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Enter sighting code',
                                    style: GoogleFonts.karla(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextField(
                                    key: const ValueKey('scan_code_field'),
                                    controller: codeController,
                                    maxLength: 6,
                                    textCapitalization:
                                        TextCapitalization.characters,
                                    textInputAction: TextInputAction.done,
                                    onSubmitted: onSubmitCode,
                                    style: GoogleFonts.karla(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: ink,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: 'e.g. KHT482',
                                      hintStyle: GoogleFonts.karla(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: muted,
                                      ),
                                      counterText: '',
                                      filled: true,
                                      fillColor: cream,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: const BorderSide(
                                          color: border,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        borderSide: const BorderSide(
                                          color: green,
                                          width: 1.6,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                key: const ValueKey('scan_code_submit_button'),
                                onPressed: () =>
                                    onSubmitCode(codeController.text),
                                style: FilledButton.styleFrom(
                                  backgroundColor: green,
                                  foregroundColor: white,
                                  elevation: 0,
                                  minimumSize: const Size.fromHeight(52),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  'Link code',
                                  style: GoogleFonts.karla(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: onClose,
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: green,
                                  minimumSize: const Size.fromHeight(52),
                                  side: const BorderSide(color: border),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  'Close',
                                  style: GoogleFonts.karla(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
