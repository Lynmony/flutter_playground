import 'package:equatable/equatable.dart';

class ExploreHighlight extends Equatable {
  const ExploreHighlight({
    required this.id,
    required this.title,
    required this.summary,
  });

  final int id;
  final String title;
  final String summary;

  @override
  List<Object> get props => [id, title, summary];
}
