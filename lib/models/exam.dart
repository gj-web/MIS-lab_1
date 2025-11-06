class Exam{
  final String subjectName;
  final DateTime date;
  final List<String> rooms;
  final bool isPassed;

  Exam({
    required this.subjectName,
    required this.date,
    required this.rooms,
    this.isPassed = false});
}