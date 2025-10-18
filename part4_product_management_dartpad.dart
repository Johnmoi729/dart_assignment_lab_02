// Bài tập lớn 4: Quản lý danh sách sản phẩm (chạy trên DartPad)

void main() {
  // Dữ liệu mẫu
  List<Map<String, dynamic>> products = [
    {'name': 'Laptop', 'price': 1500.0, 'quantity': 5},
    {'name': 'Điện thoại', 'price': 800.0, 'quantity': 12},
    {'name': 'Tai nghe', 'price': 100.0, 'quantity': 8},
    {'name': 'Bàn phím', 'price': 50.0, 'quantity': 20},
    {'name': 'Chuột', 'price': 30.0, 'quantity': 15}
  ];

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
  print('Danh sách sản phẩm:');
  for (var product in products) {
    print(
        '${product['name']}: Giá ${product['price']}, Tồn kho ${product['quantity']}');
  }
  print('Tổng giá trị kho: ${totalValue.toStringAsFixed(2)}');
  print(
      'Sản phẩm giá cao nhất: ${maxProduct['name']}, Giá ${maxProduct['price']}');
  print(
      'Sản phẩm giá thấp nhất: ${minProduct['name']}, Giá ${minProduct['price']}');
  print('Sản phẩm tồn kho thấp (<10):');
  for (var product in lowStock) {
    print('${product['name']}: Giá ${product['price']}');
  }
}
