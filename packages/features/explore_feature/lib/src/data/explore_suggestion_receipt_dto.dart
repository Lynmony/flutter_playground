import 'explore_suggestion_receipt.dart';

class ExploreSuggestionReceiptDto {
  const ExploreSuggestionReceiptDto({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
  });

  factory ExploreSuggestionReceiptDto.fromJson(Map<String, dynamic> json) {
    return ExploreSuggestionReceiptDto(
      id: json['id'] as int,
      userId: json['userId'] as int,
      title: json['title'] as String,
      description: json['body'] as String,
    );
  }

  final int id;
  final int userId;
  final String title;
  final String description;

  ExploreSuggestionReceipt toModel() {
    return ExploreSuggestionReceipt(
      id: id,
      userId: userId,
      title: title,
      description: description.trim(),
    );
  }
}
