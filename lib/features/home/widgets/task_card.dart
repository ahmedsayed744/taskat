import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskat/core/services/firebase_service.dart';
import 'package:taskat/features/home/models/task_model.dart';
import 'package:taskat/features/home/widgets/task_bottom_sheet.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;
  final FirebaseService firebaseService;

  const TaskCard({
    super.key,
    required this.task,
    required this.firebaseService,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        title: Text(
          task.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(task.description),
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Edit
            IconButton(
              icon: const Icon(
                Icons.edit,
                color: Colors.blue,
              ),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => TaskBottomSheet(
                    task: task,
                  ),
                );
              },
            ),

            const Gap(8),

            /// Delete
            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: () async {
                await firebaseService.deleteTask(task.id);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Task Deleted"),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}