// Bài tập 3.2: Lọc danh sách sinh viên (chạy trên DartPad)

void main() {
  List<Map<String, dynamic>> students = [
    {'name': 'An', 'score': 8.5},
    {'name': 'Bình', 'score': 7.0},
    {'name': 'Cường', 'score': 9.0},
    {'name': 'Đức', 'score': 8.2},
    {'name': 'Hùng', 'score': 6.5}
  ];

  // Lọc sinh viên có điểm >= 8.0
  List<Map<String, dynamic>> highScores =
      students.where((s) => s['score'] >= 8.0).toList();

  // Sắp xếp theo điểm giảm dần
  highScores.sort((a, b) => b['score'].compareTo(a['score']));

  // In kết quả
  print('Danh sách sinh viên đạt điểm cao:');
  for (var student in highScores) {
    print('${student['name']}: ${student['score']}');
  }
}
