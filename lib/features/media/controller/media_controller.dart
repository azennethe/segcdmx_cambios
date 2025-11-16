import 'package:image_picker/image_picker.dart';
import 'package:segcdmx_app/core/services/media_service.dart';

class MediaController {
  final MediaService _media = MediaService.instance;

  Future<XFile?> takePhoto() async => await _media.pickImageFromCamera();
  Future<XFile?> takeVideo() async => await _media.pickVideoFromCamera();
  Future<XFile?> pickFromGallery() async => await _media.pickImageFromGallery();
  Future<List<XFile>?> pickMultipleFromGallery() async =>
      await _media.pickMultiImageFromGallery();
}
