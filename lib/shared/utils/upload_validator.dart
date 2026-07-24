import 'dart:typed_data';

class UploadValidator {
  UploadValidator._();

  static const _jpegHeader = [0xFF, 0xD8, 0xFF];
  static const _pngHeader = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];

  static bool isValidImage(Uint8List bytes) {
    if (bytes.length < 12) return false;
    return _isJpeg(bytes) || _isPng(bytes) || _isWebP(bytes) || _isHeic(bytes);
  }

  static bool _isJpeg(Uint8List bytes) {
    if (bytes.length < 3) return false;
    for (int i = 0; i < _jpegHeader.length; i++) {
      if (bytes[i] != _jpegHeader[i]) return false;
    }
    return true;
  }

  static bool _isPng(Uint8List bytes) {
    if (bytes.length < _pngHeader.length) return false;
    for (int i = 0; i < _pngHeader.length; i++) {
      if (bytes[i] != _pngHeader[i]) return false;
    }
    return true;
  }

  static bool _isWebP(Uint8List bytes) {
    if (bytes.length < 12) return false;
    if (bytes[0] != 0x52 || bytes[1] != 0x49 || bytes[2] != 0x46 || bytes[3] != 0x46) return false;
    if (bytes[8] != 0x57 || bytes[9] != 0x45 || bytes[10] != 0x42 || bytes[11] != 0x50) return false;
    return true;
  }

  static bool _isHeic(Uint8List bytes) {
    if (bytes.length < 12) return false;
    if (bytes[4] != 0x66 || bytes[5] != 0x74 || bytes[6] != 0x79 || bytes[7] != 0x70) return false;
    final majorBrand = String.fromCharCodes(bytes.sublist(8, 12));
    return majorBrand == 'heic' || majorBrand == 'heix' || majorBrand == 'hevc' || majorBrand == 'hevx' || majorBrand == 'mif3' || majorBrand == 'msf1';
  }
}
