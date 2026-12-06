import 'package:flutter/material.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;

  const ExamCountBadge({
    super.key,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Chip(
              avatar: const Icon(Icons.event_note, color: Colors.white),
              backgroundColor: Colors.indigo,
              label: Text(
                'Вкупно испити: $count',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}