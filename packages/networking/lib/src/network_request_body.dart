abstract class NetworkRequestBody {
  const NetworkRequestBody();
}

class JsonRequestBody extends NetworkRequestBody {
  const JsonRequestBody(this.value);

  final Object? value;
}

class MultipartRequestBody extends NetworkRequestBody {
  const MultipartRequestBody({this.fields = const [], this.files = const []});

  final List<MultipartField> fields;
  final List<MultipartFileData> files;
}

class MultipartField {
  const MultipartField(this.name, this.value);

  final String name;
  final Object? value;
}

class MultipartFileData {
  const MultipartFileData.fromBytes({
    required this.fieldName,
    required this.bytes,
    required this.fileName,
    this.contentType,
  }) : filePath = null;

  const MultipartFileData.fromPath({
    required this.fieldName,
    required this.filePath,
    this.fileName,
    this.contentType,
  }) : bytes = null;

  final String fieldName;
  final List<int>? bytes;
  final String? filePath;
  final String? fileName;
  final String? contentType;
}
