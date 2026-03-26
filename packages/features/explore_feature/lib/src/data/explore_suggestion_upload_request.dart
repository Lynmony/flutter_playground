import 'package:equatable/equatable.dart';
import 'package:networking/networking.dart';

class ExploreSuggestionUploadRequest extends Equatable {
  const ExploreSuggestionUploadRequest({
    required this.userId,
    required this.title,
    required this.description,
    required this.attachment,
  });

  final int userId;
  final String title;
  final String description;
  final ExploreSuggestionAttachment attachment;

  @override
  List<Object> get props => [userId, title, description, attachment];
}

class ExploreSuggestionAttachment extends Equatable {
  const ExploreSuggestionAttachment({
    required this.fileName,
    required this.bytes,
    this.contentType = 'image/jpeg',
  });

  final String fileName;
  final List<int> bytes;
  final String contentType;

  MultipartFileData toMultipartFileData({required String fieldName}) {
    return MultipartFileData.fromBytes(
      fieldName: fieldName,
      bytes: bytes,
      fileName: fileName,
      contentType: contentType,
    );
  }

  @override
  List<Object> get props => [fileName, bytes, contentType];
}
