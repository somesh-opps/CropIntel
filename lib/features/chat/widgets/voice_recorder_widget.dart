// lib/features/chat/widgets/voice_recorder_widget.dart
// Hold-to-record UI placeholder. Actual recording uses `record` package.

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _kAccent = Color(0xFF00C6A7);
const Color _kSurfaceLight = Color(0xFF1E1E2E);
const Color _kTextPrimary = Color(0xFFFFFFFF);

class VoiceRecorderWidget extends StatefulWidget {
  final VoidCallback? onRecordingComplete;

  const VoiceRecorderWidget({super.key, this.onRecordingComplete});

  @override
  State<VoiceRecorderWidget> createState() => _VoiceRecorderWidgetState();
}

class _VoiceRecorderWidgetState extends State<VoiceRecorderWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  int _seconds = 0;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _startTimer();
  }

  void _startTimer() {
    _isRecording = true;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || !_isRecording) return false;
      setState(() => _seconds++);
      return true;
    });
  }

  @override
  void dispose() {
    _isRecording = false;
    _pulseController.dispose();
    super.dispose();
  }

  String _formatDuration(int totalSeconds) {
    final m = totalSeconds ~/ 60;
    final s = totalSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _kSurfaceLight,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          // Animated red dot
          AnimatedBuilder(
            animation: _pulseController,
            builder: (_, __) => Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.redAccent
                    .withValues(alpha: 0.5 + 0.5 * _pulseController.value),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Timer
          Text(
            _formatDuration(_seconds),
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: _kTextPrimary,
            ),
          ),
          const Spacer(),
          Text(
            '‹ Slide to cancel',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: _kAccent.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
