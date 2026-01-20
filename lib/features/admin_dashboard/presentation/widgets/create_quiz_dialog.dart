import 'package:flutter/material.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/view/quiz_creation_page.dart';

class CreateQuizDialog extends StatefulWidget {
  const CreateQuizDialog({super.key});

  @override
  State<CreateQuizDialog> createState() => _CreateQuizDialogState();
}

class _CreateQuizDialogState extends State<CreateQuizDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quizCountController = TextEditingController();
  int _duration = 10;
  bool _isActive = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      color: Colors.white.withValues(alpha: 0.2),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Create New Quiz",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(labelText: "Quiz Title"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter quiz title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: InputDecoration(labelText: "Description"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter quiz description';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _quizCountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: "QuizCount"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter quiz count';
                      }
                      return null;
                    },
                  ),
                  Row(
                    children: [
                      Icon(Icons.timer, color: AppShades.blue),
                      const SizedBox(width: 12),
                      Text(
                        "Duration : ",
                        style: TextStyle(color: AppShades.grey),
                      ),
                      const SizedBox(width: 12),
                      DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: _duration,
                          items: [5, 10, 15, 30]
                              .map(
                                (mins) => DropdownMenuItem(
                                  value: mins,
                                  child: Text("$mins minutes"),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            setState(() => _duration = value!);
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text("Active"),
                    subtitle: const Text("Enable quiz for users"),
                    activeThumbColor: AppShades.blue,
                    value: _isActive,
                    onChanged: (value) {
                      setState(() => _isActive = value);
                    },
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Cancel"),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => QuizCreationPage(
                                    title: _titleController.text.trim(),
                                    description: _descriptionController.text
                                        .trim(),
                                    duration: _duration,
                                    isActive: _isActive,
                                    quizCount: int.parse(
                                      _quizCountController.text,
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppShades.blue,
                            foregroundColor: AppShades.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Create Quiz"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
