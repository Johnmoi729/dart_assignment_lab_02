// Bài tập 1.1: Tìm các số chia hết cho 3 và 5 trong khoảng (chạy trên DartPad)

void main() {
  // Nhập hai số nguyên dương a và b (a < b)
  int a = 1;
  int b = 100;

  List<int> numbers = [];
  int sum = 0;

  // Tìm các số chia hết cho cả 3 và 5
  for (int i = a; i <= b; i++) {
    if (i % 3 == 0 && i % 5 == 0) {
      numbers.add(i);
      sum += i;
    }
  }

  // In kết quả
  print('Các số chia hết cho 3 và 5 trong khoảng [$a, $b]:');
  print(numbers.join(', '));
  print('Tổng: $sum');
}
