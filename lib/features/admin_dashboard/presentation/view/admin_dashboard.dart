import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_bloc.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_event.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_state.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/widgets/build_quiz_card.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/widgets/create_quiz_dialog.dart';

class AdminDashboard extends StatefulWidget {
  final String role;
  const AdminDashboard({super.key, required this.role});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizBloc>().add(GetAllQuizzesEvent());
    });
  }

  void _showCreateQuizDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const CreateQuizDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateQuizDialog,
        icon: const Icon(Icons.add),
        label: const Text("Create Quiz"),
        backgroundColor: AppShades.blue,
        foregroundColor: AppShades.white,
        elevation: 4,
      ),
      appBar: AppBar(
        backgroundColor: AppShades.white,
        leading: SizedBox(),
        title: Text(
          "${widget.role[0].toUpperCase()}${widget.role.substring(1)} Dashboard",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<QuizBloc, QuizState>(
        listener: (context, state) {
          if (state is QuizLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Quiz updated successfully")),
            );
          }
        },
        builder: (context, state) {
          if (state is QuizLoading) {
            return const Center(child: CupertinoActivityIndicator());
          }

          if (state is QuizLoaded) {
            if (state.quizzes.isEmpty) {
              return emptyQuiz();
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.quizzes.length,
              itemBuilder: (context, index) {
                return BuildQuizCard(quiz: state.quizzes[index]);
              },
            );
          }

          if (state is QuizError) {
            return Center(
              child: Text(
                state.message,
                style: TextStyle(color: AppShades.black),
              ),
            );
          }
          // return SizedBox();
          return emptyQuiz();
        },
      ),
    );
  }

  Center emptyQuiz() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.quiz_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            "No quizzes yet",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          Text(
            "Create your first quiz to get started",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
