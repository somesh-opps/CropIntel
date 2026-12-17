// lib/features/chat/widgets/media_preview_widget.dart
// Shows a preview of image/file before sending

import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);

class MediaPreviewWidget extends StatelessWidget {
  final File file;
  final String type; // "image" | "file"
  final VoidCallback onSend;
  final VoidCallback onCancel;

  const MediaPreviewWidget({
    super.key,
    required this.file,
    required this.type,
    required this.onSend,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _kBackground.withValues(alpha: 0.95),
      child: SafeArea(
        child: Column(
          children: [
            // Top bar with cancel
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onCancel,
                    child: const Icon(
                      Icons.close_rounded,
                      color: _kTextPrimary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    type == 'image' ? 'Send Photo' : 'Send File',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: _kTextPrimary,
                    ),
                  ),
                ],
              ),
            ),
            // Preview
            Expanded(
              child: Center(
                child: type == 'image'
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          file,
                          fit: BoxFit.contain,
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: _kAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.insert_drive_file_rounded,
                              color: _kAccent,
                              size: 40,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            file.path.split(Platform.pathSeparator).last,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: _kTextSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
              ),
            ),
            // Send button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: onSend,
                  icon: const Icon(Icons.send_rounded, size: 20),
                  label: Text(
                    'Send',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kAccent,
                    foregroundColor: _kTextPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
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
