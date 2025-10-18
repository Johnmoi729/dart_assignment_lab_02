// Bài tập 1.2: Tính giai thừa và kiểm tra số mạnh (chạy trên DartPad)
// Số mạnh: tổng giai thừa các chữ số bằng chính nó (ví dụ: 145 = 1! + 4! + 5!)

void main() {
  int n = 145;
  int temp = n;
  int factorialSum = 0;

  // Tính tổng giai thừa các chữ số
  while (temp > 0) {
    int digit = temp % 10;
    int fact = 1;
    for (int i = 1; i <= digit; i++) {
      fact *= i;
    }
    factorialSum += fact;
    temp ~/= 10;
  }

  // In kết quả
  print('Giai thừa của $n: ${calculateFactorial(n)}');
  print('$n ${factorialSum == n ? "là" : "không phải"} số mạnh');
}

// Hàm tính giai thừa
int calculateFactorial(int n) {
  int result = 1;
  while (n > 0) {
    result *= n;
    n--;
  }
  return result;
}
