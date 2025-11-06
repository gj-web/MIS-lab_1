import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab_1/models/exam.dart';
import 'package:intl/intl.dart';



class ExamDetails extends StatelessWidget{
  final Exam exam;

  ExamDetails({super.key,
    required this.exam});

  String _timeUntilExam() {
    final now = DateTime.now();
    final diff = exam.date.difference(now);
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '${days.abs()} дена, ${hours.abs()} часа';
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy');
    final timeFormat = DateFormat('HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Датум: ${dateFormat.format(exam.date)}',
                style: const TextStyle(fontSize: 18)),
            Text('Време: ${timeFormat.format(exam.date)}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Простории: ${exam.rooms.join(', ')}',
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text('Преостанато време: ${_timeUntilExam()}',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}