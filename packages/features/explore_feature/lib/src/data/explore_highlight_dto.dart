import 'explore_highlight.dart';

class ExploreHighlightDto {
  const ExploreHighlightDto({
    required this.id,
    required this.title,
    required this.body,
  });

  factory ExploreHighlightDto.fromJson(Map<String, dynamic> json) {
    return ExploreHighlightDto(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }

  final int id;
  final String title;
  final String body;

  ExploreHighlight toModel() {
    return ExploreHighlight(id: id, title: title, summary: body.trim());
  }
}
