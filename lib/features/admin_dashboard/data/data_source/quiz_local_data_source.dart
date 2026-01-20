import 'package:path/path.dart';
import 'package:quiz_app/features/admin_dashboard/data/models/quiz_model.dart';
import 'package:sqflite/sqflite.dart';

class QuizLocalDataSource {
  static Database? _db;

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'quiz.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE quiz(
            id TEXT PRIMARY KEY,
            title TEXT,
            description TEXT,
            duration INTEGER,
            isActive INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE question(
            id TEXT PRIMARY KEY,
            quizId TEXT,
            text TEXT,
            options TEXT,
            correctAnswerIndex INTEGER
          )
        ''');
      },
    );
  }

  Future<void> insertQuiz(QuizModel quiz) async {
    final db = await database;

    await db.insert(
      'quiz',
      quiz.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    for (final q in quiz.questions) {
      final question = QuestionModel(
        id: q.id,
        text: q.text,
        options: q.options,
        correctAnswerIndex: q.correctAnswerIndex,
      );

      await db.insert(
        'question',
        question.toJson(quiz.id),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<void> deleteQuiz(String quizId) async {
    final db = await database;

    await db.delete('question', where: 'quizId = ?', whereArgs: [quizId]);

    await db.delete('quiz', where: 'id = ?', whereArgs: [quizId]);
  }

  Future<List<QuizModel>> getAllQuizzes() async {
    final db = await database;

    final quizRes = await db.query('quiz');
    final questionRes = await db.query('question');

    return quizRes.map((quizJson) {
      final questions = questionRes
          .where((q) => q['quizId'] == quizJson['id'])
          .map((q) => QuestionModel.fromJson(q))
          .toList();

      return QuizModel.fromJson(quizJson).copyWith(questions: questions);
    }).toList();
  }

  Future<void> updateQuizStatus({
    required String quizId,
    required bool isActive,
  }) async {
    final db = await database;

    await db.update(
      'quiz',
      {'isActive': isActive ? 1 : 0},
      where: 'id = ?',
      whereArgs: [quizId],
    );
  }
}
