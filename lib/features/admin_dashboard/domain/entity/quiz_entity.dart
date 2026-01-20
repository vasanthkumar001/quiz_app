class QuizEntity {
  final String id;
  final String title;
  final String description;
  final int duration;
  final bool isActive;
  final List<QuestionEntity> questions;

  QuizEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.isActive,
    required this.questions,
  });

  QuizEntity copyWith({
    String? id,
    String? title,
    String? description,
    int? duration,
    bool? isActive,
    List<QuestionEntity>? questions,
  }) {
    return QuizEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      isActive: isActive ?? this.isActive,
      questions: questions ?? this.questions,
    );
  }
}

class QuestionEntity {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;

  QuestionEntity({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });

  QuestionEntity copyWith({
    String? id,
    String? text,
    List<String>? options,
    int? correctAnswerIndex,
  }) {
    return QuestionEntity(
      id: id ?? this.id,
      text: text ?? this.text,
      options: options ?? this.options,
      correctAnswerIndex: correctAnswerIndex ?? this.correctAnswerIndex,
    );
  }

  @override
  String toString() {
    // TODO: implement toString
    return "Question( id: $id, text: $text ,options:$options,correctAnswerIndex:$correctAnswerIndex)";
  }
}
