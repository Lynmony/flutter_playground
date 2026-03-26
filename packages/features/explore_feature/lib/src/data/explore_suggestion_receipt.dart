import 'package:equatable/equatable.dart';

class ExploreSuggestionReceipt extends Equatable {
  const ExploreSuggestionReceipt({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
  });

  final int id;
  final int userId;
  final String title;
  final String description;

  @override
  List<Object> get props => [id, userId, title, description];
}
