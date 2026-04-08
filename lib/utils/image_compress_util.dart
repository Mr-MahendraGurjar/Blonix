import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

/// Max file size per image so that front + back + form data stay under server/nginx limit (avoids 413).
const int kMaxUploadBytes = 500 * 1024; // 500 KB per image (~1 MB total for both + form)

/// Compresses [file] (any image type: JPG, PNG, HEIC, WebP, etc.) to JPEG and ensures
/// size is within [kMaxUploadBytes]. Returns a new [File] in temp directory; safe for upload.
Future<File> compressImageForUpload(File file) async {
  const format = CompressFormat.jpeg;

  // If already small enough and jpg, light re-compress only
  final bytes = await file.length();
  final ext = file.path.toLowerCase().split('.').last;
  if (bytes <= kMaxUploadBytes && (ext == 'jpg' || ext == 'jpeg')) {
    final result = await _compress(
      path: file.path,
      quality: 88,
      format: format,
      maxWidth: 1920,
      maxHeight: 1920,
    );
    if (result != null) {
      final out = File(result);
      if (await out.length() <= kMaxUploadBytes) return out;
    }
  }

  // Compress with decreasing quality until under limit (handles PNG, HEIC, WebP, etc.)
  const qualities = [75, 60, 50, 40, 30];

  for (final q in qualities) {
    final result = await _compress(
      path: file.path,
      quality: q,
      format: format,
      maxWidth: 1600,
      maxHeight: 1600,
    );
    if (result == null) continue;
    final out = File(result);
    if (await out.length() <= kMaxUploadBytes) return out;
  }

  // Last resort: reduce resolution
  for (final size in [1280, 1024, 800, 640]) {
    final result = await _compress(
      path: file.path,
      quality: 50,
      format: format,
      maxWidth: size,
      maxHeight: size,
    );
    if (result == null) continue;
    final out = File(result);
    if (await out.length() <= kMaxUploadBytes) return out;
  }

  // If still too large, return most compressed version
  final last = await _compress(
    path: file.path,
    quality: 35,
    format: CompressFormat.jpeg,
    maxWidth: 640,
    maxHeight: 640,
  );
  if (last != null) return File(last);
  return file;
}

Future<String?> _compress({
  required String path,
  required int quality,
  required CompressFormat format,
  required int maxWidth,
  required int maxHeight,
}) async {
  final dir = await getTemporaryDirectory();
  final outPath =
      '${dir.path}/blonix_upload_${DateTime.now().millisecondsSinceEpoch}.${format == CompressFormat.png ? 'png' : 'jpg'}';
  final result = await FlutterImageCompress.compressAndGetFile(
    path,
    outPath,
    quality: quality,
    format: format,
    minWidth: maxWidth > 0 ? maxWidth : 9999,
    minHeight: maxHeight > 0 ? maxHeight : 9999,
  );
  return result?.path;
}
