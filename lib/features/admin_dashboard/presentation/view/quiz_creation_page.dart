import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_bloc.dart';

import '../bloc/quiz_event.dart';

class QuizCreationPage extends StatefulWidget {
  final String title;
  final String description;
  final int duration;
  final bool isActive;
  final int quizCount;
  const QuizCreationPage({
    super.key,
    required this.title,
    required this.quizCount,
    required this.description,
    required this.duration,
    required this.isActive,
  });

  @override
  State<QuizCreationPage> createState() => _QuizCreationPageState();
}

class _QuizCreationPageState extends State<QuizCreationPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late final List<QuestionFormModel> questionForms;

  @override
  void initState() {
    super.initState();
    questionForms = List.generate(widget.quizCount, (_) => QuestionFormModel());
  }

  void _onNext() {
    final currentForm = questionForms[_currentPage];

    if (currentForm.formKey.currentState!.validate()) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _onSubmit() {
    final lastForm = questionForms[_currentPage];

    if (!lastForm.formKey.currentState!.validate()) return;

    final questions = questionForms.map((form) {
      return QuestionEntity(
        text: form.questionController.text,
        options: form.optionControllers.map((e) => e.text).toList(),
        correctAnswerIndex: int.parse(form.correctOptionController.text) - 1,
        id: form.idController.toString(),
      );
    }).toList();
    final quiz = QuizEntity(
      id: DateTime.now().toString(),
      title: widget.title,
      description: widget.description,
      duration: widget.duration,
      isActive: widget.isActive,
      questions: questions,
    );
    context.read<QuizBloc>().add(AddQuizEvent(quiz));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppShades.white,
        title: Text("${widget.title} quiz"),
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [Text("Total : ${widget.quizCount}")],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 12.h),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.quizCount,
                physics: NeverScrollableScrollPhysics(),
                pageSnapping: false,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final formModel = questionForms[index];
                  formModel.idController = index + 1;
                  return Form(
                    key: formModel.formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Enter Question - ${index + 1}"),
                        const SizedBox(height: 12),

                        TextFormField(
                          controller: formModel.questionController,
                          decoration: InputDecoration(labelText: "Question "),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter question';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        Text("Enter correct option number"),
                        const SizedBox(height: 12),

                        TextFormField(
                          controller: formModel.correctOptionController,
                          decoration: InputDecoration(
                            labelText: "option number",
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter correct option number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        const Text("Enter the options"),
                        Expanded(
                          child: ListView.builder(
                            itemCount: 4,

                            itemBuilder: (context, optIndex) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10.0,
                                ),
                                child: TextFormField(
                                  controller:
                                      formModel.optionControllers[optIndex],
                                  decoration: InputDecoration(
                                    labelText: "Option ${index + 1} ",
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter question';
                                    }
                                    return null;
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: _currentPage == 0
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.spaceEvenly,
              children: [
                ?_currentPage == 0
                    ? null
                    : QuizButton(
                        onTap: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        name: "Previous",
                      ),
                QuizButton(
                  onTap: widget.quizCount - 1 == _currentPage
                      ? _onSubmit
                      : _onNext,
                  name: widget.quizCount - 1 == _currentPage
                      ? "Submit"
                      : "Next",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuestionFormModel {
  final formKey = GlobalKey<FormState>();
  final questionController = TextEditingController();
  final correctOptionController = TextEditingController();
  late int idController;
  final List<TextEditingController> optionControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
}

class QuizButton extends StatelessWidget {
  final VoidCallback onTap;
  final String name;
  const QuizButton({super.key, required this.onTap, required this.name});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45.h,
      width: 0.3.sw,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(backgroundColor: AppShades.blue),
        child: Text(name, style: TextStyle(color: AppShades.white)),
      ),
    );
  }
}
