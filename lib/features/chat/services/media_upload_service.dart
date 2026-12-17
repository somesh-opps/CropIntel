// lib/features/chat/services/media_upload_service.dart
// Uploads file to Flask which stores it in MongoDB GridFS and returns a URL

import 'dart:io';
import 'dart:convert';

import 'package:cropintel/api_service.dart';
import 'package:http/http.dart' as http;

class MediaUploadService {
  static String get _base => '${ApiService.baseUrl}/api';

  /// BACKEND: POST /api/upload (multipart/form-data with 'file' field)
  /// Flask stores the file in GridFS, returns {"url": "http://.../api/media/<file_id>", "file_id": "..."}
  Future<String?> uploadFile(File file, String userId) async {
    final req = http.MultipartRequest('POST', Uri.parse('$_base/upload'));
    req.headers['X-User-Id'] = userId;
    req.files.add(await http.MultipartFile.fromPath('file', file.path));

    final response = await req.send();
    final body = await response.stream.bytesToString();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(body);
    }
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    return decoded['url'] as String?;
  }
}
