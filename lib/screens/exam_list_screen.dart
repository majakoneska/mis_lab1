import 'package:flutter/material.dart';
import '../../models/exam.dart';
import '../../widgets/exam_card.dart';
import '../screens/exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final List<Exam> exams = [
    Exam(subjectName: 'Калкулус', dateTime: DateTime(2025, 11, 31, 9, 0), rooms: ['b2.2'], isPassed: true),
    Exam(subjectName: 'Мрежна безбедност', dateTime: DateTime(2025, 12, 10, 10, 0), rooms: ['lab3']),
    Exam(subjectName: 'Бази на податоци', dateTime: DateTime(2026, 2, 20, 8, 30), rooms: ['lab13']),
    Exam(subjectName: 'Менаџмент', dateTime: DateTime(2025, 3, 1, 9, 0), rooms: ['215']),
    Exam(subjectName: 'Интернет на нештата', dateTime: DateTime(2025, 3, 25, 8, 0), rooms: ['200ab']),
    Exam(subjectName: 'Дистрибуирани системи', dateTime: DateTime(2025, 12, 30, 9, 0), rooms: ['lab13']),
    Exam(subjectName: 'Мобилни информациски системи', dateTime: DateTime(2025, 12, 15, 11, 0), rooms: ['lab2']),
    Exam(subjectName: 'Оперативни системи', dateTime: DateTime(2025, 5, 10, 8, 0), rooms: ['lab200v']),
    Exam(subjectName: 'Пресметување во облак', dateTime: DateTime(2025, 4, 15, 9, 0), rooms: ['lab12']),
    Exam(subjectName: 'Веб програмирање', dateTime: DateTime(2025, 3, 20, 10, 30), rooms: ['lab3']),

  ];

  ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 222048'),
        backgroundColor: Colors.indigo,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                final exam = exams[index];
                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.blueGrey,
            child: Text(
              'Вкупно испити: ${exams.length}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}