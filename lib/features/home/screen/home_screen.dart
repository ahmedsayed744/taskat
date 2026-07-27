import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:taskat/core/services/firebase_service.dart';
import 'package:taskat/features/home/models/task_model.dart';
import 'package:taskat/features/home/widgets/empty_task_widget.dart';
import 'package:taskat/features/home/widgets/task_bottom_sheet.dart';
import 'package:taskat/features/home/widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final FirebaseService firebaseService = FirebaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Taskat"), actions: [
        IconButton(
  icon: const Icon(Icons.language),
  onPressed: () {
    if (context.locale.languageCode == "en") {
      context.setLocale(const Locale("ar"));
    } else {
      context.setLocale(const Locale("en"));
    }
  },
)
      ],),
      body: StreamBuilder<List<TaskModel>>(
        stream: firebaseService.streamTasks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          final tasks = snapshot.data ?? [];
          if (tasks.isEmpty) {
            return const EmptyTaskWidget();
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return TaskCard(
                task: tasks[index],
                firebaseService: firebaseService,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => const TaskBottomSheet(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
