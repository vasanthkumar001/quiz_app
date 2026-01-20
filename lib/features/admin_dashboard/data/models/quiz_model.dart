import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';

class QuizModel extends QuizEntity {
  QuizModel({
    required super.id,
    required super.title,
    required super.description,
    required super.duration,
    required super.isActive,
    required super.questions,
  });
  @override
  QuizModel copyWith({
    String? id,
    String? title,
    String? description,
    int? duration,
    bool? isActive,
    List<QuestionEntity>? questions,
  }) {
    return QuizModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      isActive: isActive ?? this.isActive,
      questions: questions ?? this.questions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'duration': duration,
      'isActive': isActive ? 1 : 0,
    };
  }

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      duration: json['duration'],
      isActive: json['isActive'] == 1,
      questions: [],
    );
  }
}

class QuestionModel extends QuestionEntity {
  QuestionModel({
    required super.id,
    required super.text,
    required super.options,
    required super.correctAnswerIndex,
  });

  @override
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

  Map<String, dynamic> toJson(String quizId) {
    return {
      'id': id,
      'quizId': quizId,
      'text': text,
      'options': options.join(','), // stored as CSV
      'correctAnswerIndex': correctAnswerIndex,
    };
  }

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      text: json['text'],
      options: (json['options'] as String).split(','),
      correctAnswerIndex: json['correctAnswerIndex'],
    );
  }
}
