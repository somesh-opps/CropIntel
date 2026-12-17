// lib/features/chat/screens/create_community_screen.dart

import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cropintel/user_session.dart';
import '../services/chat_service.dart';
import '../services/media_upload_service.dart';

const Color _kBg = Color(0xFF0A0A0F);
const Color _kSl = Color(0xFF1E1E2E);
const Color _kAc = Color(0xFF00C6A7);
const Color _kTp = Color(0xFFFFFFFF);
const Color _kTs = Color(0xFF9E9EB8);
const Color _kBr = Color(0xFF2A2A3E);

class CreateCommunityScreen extends StatefulWidget {
  const CreateCommunityScreen({super.key});
  @override
  State<CreateCommunityScreen> createState() => _CreateCommunityScreenState();
}

class _CreateCommunityScreenState extends State<CreateCommunityScreen> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  File? _banner;
  bool _creating = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickBanner() async {
    final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery, imageQuality: 85);
    if (picked != null) setState(() => _banner = File(picked.path));
  }

  Future<void> _create() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _creating = true);
    try {
      final me = UserSession.instance.userId;
      String? bannerUrl;
      if (_banner != null) {
        bannerUrl = await MediaUploadService().uploadFile(_banner!, me);
      }
      await ChatService().createCommunity({
        'name': _nameCtrl.text.trim(),
        'description': _descCtrl.text.trim(),
        if (bannerUrl != null) 'banner_url': bannerUrl,
      }, me);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Community created!', style: GoogleFonts.poppins()),
          backgroundColor: _kAc,
        ));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _creating = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Failed to create', style: GoogleFonts.poppins()),
          backgroundColor: Colors.redAccent,
        ));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg, elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: _kTp, size: 20),
            onPressed: () => Navigator.pop(context)),
        title: Text('Create Community',
            style: GoogleFonts.poppins(
                fontSize: 18, fontWeight: FontWeight.w600, color: _kTp)),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              // Banner picker
              GestureDetector(
                onTap: _pickBanner,
                child: Container(
                  width: double.infinity, height: 160,
                  decoration: BoxDecoration(
                    color: _kSl, borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _kBr),
                    image: _banner != null
                        ? DecorationImage(
                            image: FileImage(_banner!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: _banner == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo_rounded,
                                color: _kTs.withValues(alpha: 0.5), size: 36),
                            const SizedBox(height: 8),
                            Text('Add banner image (optional)',
                                style: GoogleFonts.poppins(
                                    fontSize: 13, color: _kTs)),
                          ])
                      : null,
                ),
              ),
              const SizedBox(height: 24),
              // Name
              TextFormField(
                controller: _nameCtrl, maxLength: 50,
                style: GoogleFonts.poppins(fontSize: 14, color: _kTp),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Name required' : null,
                decoration: _inputDeco('Community Name'),
              ),
              const SizedBox(height: 16),
              // Description
              TextFormField(
                controller: _descCtrl, maxLength: 200, maxLines: 4,
                style: GoogleFonts.poppins(fontSize: 14, color: _kTp),
                decoration: _inputDeco('Description (optional)'),
              ),
              const SizedBox(height: 32),
              // Create button
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: _creating ? null : _create,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kAc, foregroundColor: _kTp,
                    disabledBackgroundColor: _kAc.withValues(alpha: 0.4),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: _creating
                      ? const SizedBox(width: 22, height: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: _kTp))
                      : Text('Create Community',
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: GoogleFonts.poppins(fontSize: 14,
        color: _kTs.withValues(alpha: 0.5)),
    filled: true, fillColor: _kSl,
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: _kBr)),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: _kBr)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: _kAc.withValues(alpha: 0.5))),
    errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent)),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    counterStyle: GoogleFonts.poppins(fontSize: 11, color: _kTs),
  );
}
