class GameItem {
  final String id;
  final String question;
  final String answer;
  final String? imageUrl;
  final String? hint;
  final List<String>? options; // For multiple choice

  GameItem({
    required this.id,
    required this.question,
    required this.answer,
    this.imageUrl,
    this.hint,
    this.options,
  });
}

