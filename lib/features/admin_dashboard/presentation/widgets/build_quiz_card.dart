import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_bloc.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/bloc/quiz_event.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/widgets/quiz_option_bottom_sheet.dart';

class BuildQuizCard extends StatefulWidget {
  final QuizEntity quiz;
  const BuildQuizCard({super.key, required this.quiz});

  @override
  State<BuildQuizCard> createState() => _BuildQuizCardState();
}

class _BuildQuizCardState extends State<BuildQuizCard> {
  void _showQuizOptions(QuizEntity quiz) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => QuizOptionsBottomSheet(quiz: quiz),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: widget.quiz.isActive
              ? AppShades.green.withValues(alpha: 0.3)
              : AppShades.grey.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            widget.quiz.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[900],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: widget.quiz.isActive
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              widget.quiz.isActive ? "Active" : "Inactive",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: widget.quiz.isActive
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.quiz.description,
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () => _showQuizOptions(widget.quiz),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildQuizStat(
                  icon: Icons.screenshot_monitor_outlined,
                  label: "${widget.quiz.questions.length} Avg Score",
                ),
                const SizedBox(width: 16),
                _buildQuizStat(
                  icon: Icons.timer,
                  label: "${widget.quiz.duration} mins",
                ),
                const SizedBox(width: 16),
                _buildQuizStat(icon: Icons.people, label: "0 Attempts"),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Edit quiz
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppShades.blue.withValues(alpha: 0.30),
                      foregroundColor: AppShades.blue.withValues(alpha: 7),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.edit, size: 18),
                        SizedBox(width: 8),
                        Text("Edit"),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<QuizBloc>().add(
                        ToggleQuizStatusEvent(
                          quizId: widget.quiz.id,
                          isActive: !widget.quiz.isActive,
                        ),
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.quiz.isActive
                          ? AppShades.red.withValues(alpha: .40)
                          : AppShades.green.withValues(alpha: .40),
                      foregroundColor: widget.quiz.isActive
                          ? AppShades.red.withValues(alpha: 8)
                          : AppShades.green.withValues(alpha: 8),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          widget.quiz.isActive
                              ? Icons.toggle_off
                              : Icons.toggle_on,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(widget.quiz.isActive ? "Disable" : "Enable"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildQuizStat({required IconData icon, required String label}) {
  return Row(
    children: [
      Icon(icon, size: 16, color: Colors.blue),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
    ],
  );
}
