import 'package:flutter/material.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/domain/entity/quiz_entity.dart';

class QuizOptionsBottomSheet extends StatelessWidget {
  final QuizEntity quiz;

  const QuizOptionsBottomSheet({super.key, required this.quiz});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.delete, color: AppShades.red),
            title: Text("Delete Quiz", style: TextStyle(color: AppShades.red)),
            onTap: () {
              Navigator.pop(context);
              _showDeleteConfirmation(context);
            },
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Quiz"),
        content: const Text(
          "Are you sure you want to delete this quiz? This action cannot be undone.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppShades.red,
              foregroundColor: AppShades.white,
            ),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
