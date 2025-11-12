import 'package:flutter/material.dart';
import '../../../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isFuture = exam.dateTime.isAfter(DateTime.now());
    final cardColor = isFuture ? Colors.lightBlueAccent : Colors.green.shade100;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: cardColor,
        elevation: 3,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ListTile(
          title: Text(
            exam.subjectName,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16),
                  const SizedBox(width: 4),
                  Text("${exam.dateTime.day}/${exam.dateTime.month}/${exam.dateTime.year} "
                      "- ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}"),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16),
                  const SizedBox(width: 4),
                  Text(exam.rooms.join(', ')),
                ],
              ),
            ],
          ),
          trailing: Icon(
            isFuture ? Icons.schedule : Icons.check_circle,
            color: isFuture ? Colors.blue : Colors.green,
          ),
        ),
      ),
    );
  }
}