import 'package:image_picker/image_picker.dart';

class MediaService {
  static final MediaService instance = MediaService._();
  MediaService._();

  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickImageFromCamera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    return file;
  }

  Future<XFile?> pickVideoFromCamera() async {
    final XFile? file = await _picker.pickVideo(
      source: ImageSource.camera,
      maxDuration: const Duration(seconds: 30),
    );
    return file;
  }

  Future<XFile?> pickImageFromGallery() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    return file;
  }

  Future<List<XFile>?> pickMultiImageFromGallery() async {
    final List<XFile>? files = await _picker.pickMultiImage(imageQuality: 80);
    return files;
  }
}
