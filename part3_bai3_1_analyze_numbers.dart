// Bài tập 3.1: Phân tích danh sách số (chạy trên DartPad)

void main() {
  List<int> numbers = [4, 7, 2, 11, 8];
  int max = numbers[0];
  int min = numbers[0];
  double sum = 0;
  int primeCount = 0;

  // Phân tích danh sách
  for (int num in numbers) {
    if (num > max) max = num;
    if (num < min) min = num;
    sum += num;
    if (isPrime(num)) primeCount++;
  }

  double average = sum / numbers.length;

  // In kết quả
  print('Danh sách: ${numbers.join(', ')}');
  print('Lớn nhất: $max');
  print('Nhỏ nhất: $min');
  print('Trung bình: ${average.toStringAsFixed(2)}');
  print('Số nguyên tố: $primeCount');
}

// Hàm kiểm tra số nguyên tố
bool isPrime(int n) {
  if (n < 2) return false;
  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) return false;
  }
  return true;
}
