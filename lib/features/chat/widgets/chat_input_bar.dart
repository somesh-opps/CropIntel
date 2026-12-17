// lib/features/chat/widgets/chat_input_bar.dart

import 'dart:async';
import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

const Color _kBackground = Color(0xFF0A0A0F);
const Color _kSurfaceLight = Color(0xFF1E1E2E);
const Color _kAccent = Color(0xFF00C6A7);
const Color _kBorderColor = Color(0xFF2A2A3E);
const Color _kTextPrimary = Color(0xFFFFFFFF);
const Color _kTextSecondary = Color(0xFF9E9EB8);

class ChatInputBar extends StatefulWidget {
  final Function(String text) onSendText;
  final Function(File file, String type)? onSendMedia;
  final VoidCallback? onTyping;
  final VoidCallback? onStopTyping;

  const ChatInputBar({
    super.key,
    required this.onSendText,
    this.onSendMedia,
    this.onTyping,
    this.onStopTyping,
  });

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _hasText = false;
  Timer? _typingTimer;
  bool _isTypingEmitted = false;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.trim().isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }

    // Typing debounce
    if (hasText && !_isTypingEmitted) {
      _isTypingEmitted = true;
      widget.onTyping?.call();
    }

    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 2), () {
      if (_isTypingEmitted) {
        _isTypingEmitted = false;
        widget.onStopTyping?.call();
      }
    });
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSendText(text);
    _controller.clear();
    _isTypingEmitted = false;
    widget.onStopTyping?.call();
  }

  void _showAttachmentSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _kBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: _kBorderColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _attachOption(
                    Icons.camera_alt_rounded,
                    'Camera',
                    () => _pickMedia(ImageSource.camera),
                  ),
                  _attachOption(
                    Icons.photo_library_rounded,
                    'Gallery',
                    () => _pickMedia(ImageSource.gallery),
                  ),
                  _attachOption(
                    Icons.insert_drive_file_rounded,
                    'File',
                    _pickFile,
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _attachOption(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: _kAccent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _kAccent.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Icon(icon, color: _kAccent, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: _kTextSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickMedia(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked == null) return;
    widget.onSendMedia?.call(File(picked.path), 'image');
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result == null || result.files.isEmpty) return;
    final path = result.files.single.path;
    if (path == null) return;
    widget.onSendMedia?.call(File(path), 'file');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: _kBackground,
        border: Border(
          top: BorderSide(
            color: _kBorderColor.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Attachment button
            GestureDetector(
              onTap: _showAttachmentSheet,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _kSurfaceLight,
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: _kTextSecondary,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Text field
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _kSurfaceLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _focusNode.hasFocus
                        ? _kAccent.withValues(alpha: 0.4)
                        : _kBorderColor,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _kTextPrimary,
                  ),
                  maxLines: 4,
                  minLines: 1,
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      color: _kTextSecondary.withValues(alpha: 0.6),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    isDense: true,
                  ),
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _handleSend(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Send or Mic button
            GestureDetector(
              onTap: _hasText ? _handleSend : null,
              onLongPressStart: _hasText
                  ? null
                  : (_) {
                      setState(() => _isRecording = true);
                    },
              onLongPressEnd: _hasText
                  ? null
                  : (_) {
                      setState(() => _isRecording = false);
                      // TODO: Send voice recording when backend is ready
                    },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _hasText
                      ? _kAccent
                      : _isRecording
                          ? Colors.redAccent
                          : _kSurfaceLight,
                ),
                child: Icon(
                  _hasText
                      ? Icons.send_rounded
                      : _isRecording
                          ? Icons.stop_rounded
                          : Icons.mic_rounded,
                  color: _hasText || _isRecording
                      ? _kTextPrimary
                      : _kTextSecondary,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
