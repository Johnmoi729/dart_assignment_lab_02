// Bài tập lớn 4: Quản lý danh sách sản phẩm (chạy trên IDE)

import 'dart:io';

void main() {
  List<Map<String, dynamic>> products = [];
  int n = 5; // Nhập 5 sản phẩm

  // Nhập dữ liệu sản phẩm
  for (int i = 0; i < n; i++) {
    print('Nhập tên sản phẩm ${i + 1}: ');
    String? name = stdin.readLineSync();
    print('Nhập giá: ');
    double price = double.parse(stdin.readLineSync()!);
    print('Nhập số lượng tồn kho: ');
    int quantity = int.parse(stdin.readLineSync()!);

    // Kiểm tra dữ liệu hợp lệ
    if (price <= 0 || quantity < 0) {
      print('Dữ liệu không hợp lệ');
      i--;
      continue;
    }

    products.add({'name': name, 'price': price, 'quantity': quantity});
  }

  // Tính tổng giá trị kho
  double totalValue = 0;
  for (var product in products) {
    totalValue += product['price'] * product['quantity'];
  }

  // Tìm giá cao nhất và thấp nhất
  var maxProduct = products[0];
  var minProduct = products[0];
  for (var product in products) {
    if (product['price'] > maxProduct['price']) {
      maxProduct = product;
    }
    if (product['price'] < minProduct['price']) {
      minProduct = product;
    }
  }

  // Lọc sản phẩm tồn kho thấp
  List<Map<String, dynamic>> lowStock =
      products.where((p) => p['quantity'] < 10).toList();
  lowStock.sort((a, b) => a['price'].compareTo(b['price']));

  // In kết quả
  print('\n=== KẾT QUẢ ===');
  print('Danh sách sản phẩm:');
  for (var product in products) {
    print(
        '${product['name']}: Giá ${product['price']}, Tồn kho ${product['quantity']}');
  }
  print('\nTổng giá trị kho: ${totalValue.toStringAsFixed(2)}');
  print(
      'Sản phẩm giá cao nhất: ${maxProduct['name']}, Giá ${maxProduct['price']}');
  print(
      'Sản phẩm giá thấp nhất: ${minProduct['name']}, Giá ${minProduct['price']}');
  print('\nSản phẩm tồn kho thấp (<10):');
  for (var product in lowStock) {
    print('${product['name']}: Giá ${product['price']}');
  }
}
