import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lab_1/models/exam.dart';
import 'package:lab_1/screens/exam_details.dart';
import 'package:lab_1/widgets/exam_card.dart';

class ExamList extends StatelessWidget{
  final List<Exam> exams = [
    Exam(subjectName: 'Дискретна математика', date: DateTime(2025, 11, 1, 10, 0), rooms: ['A1', 'A2']),
    Exam(subjectName: 'Структурно програмирање', date: DateTime(2025, 11, 5, 12, 0), rooms: ['Lab 3']),
    Exam(subjectName: 'Бази на податоци', date: DateTime(2025, 11, 10, 9, 0), rooms: ['A3']),
    Exam(subjectName: 'Електроника', date: DateTime(2025, 11, 12, 14, 0), rooms: ['B2']),
    Exam(subjectName: 'Микропроцесори', date: DateTime(2025, 11, 15, 13, 0), rooms: ['Lab 1']),
    Exam(subjectName: 'Алгоритми', date: DateTime(2025, 11, 18, 8, 0), rooms: ['A4']),
    Exam(subjectName: 'Оперативни системи', date: DateTime(2025, 11, 20, 11, 0), rooms: ['B1']),
    Exam(subjectName: 'Интернет технологии', date: DateTime(2025, 11, 22, 10, 30), rooms: ['Lab 2']),
    Exam(subjectName: 'Менаџмент', date: DateTime(2025, 11, 24, 9, 30), rooms: ['A5']),
    Exam(subjectName: 'Е-бизнис', date: DateTime(2025, 11, 26, 15, 0), rooms: ['A2'], isPassed: true),
  ];

  ExamList({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a,b)=>a.date.compareTo(b.date));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 223017'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetails(exam: exam),
                ),
              );
            },
            child: ExamCard(exam: exam),
          );
        },
      ),
      bottomNavigationBar: Container(
        height: 50,
        color: Colors.deepPurple,
        padding: const EdgeInsets.all(12),
        child: Center(
          child: Text(
            'Вкупно испити: ${exams.length}',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

}