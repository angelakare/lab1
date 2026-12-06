import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {

  static const String studentIndex = '201035';

  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Exam> sortedExams = List<Exam>.from(examsData)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - $studentIndex'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: sortedExams.length),
    );
  }
}