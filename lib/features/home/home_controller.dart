import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'product_model.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var productList = <Product>[].obs;
  var categoryList = <String>[].obs;
  var selectedCategory = 'All'.obs;

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));
      
      var cakes = [
        Product(id: 1, title: 'Kue Coklat Lumer', description: 'Kue coklat dengan lelehan coklat yang lezat di dalamnya.', price: 50000, category: 'Coklat', thumbnail: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&q=80&w=200'),
        Product(id: 2, title: 'Bolu Pandan Keju', description: 'Bolu pandan wangi dengan taburan keju melimpah.', price: 45000, category: 'Bolu', thumbnail: 'https://images.unsplash.com/photo-1587314168485-3236d6710814?auto=format&fit=crop&q=80&w=200'),
        Product(id: 3, title: 'Strawberry Cheesecake', description: 'Cheesecake lembut dengan topping selai dan buah strawberry segar.', price: 75000, category: 'Cheesecake', thumbnail: 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?auto=format&fit=crop&q=80&w=200'),
        Product(id: 4, title: 'Brownies Panggang', description: 'Brownies panggang yang renyah di luar dan fudgy di dalam.', price: 40000, category: 'Coklat', thumbnail: 'https://images.unsplash.com/photo-1557925923-33b251dc3696?auto=format&fit=crop&q=80&w=200'),
        Product(id: 5, title: 'Red Velvet Cake', description: 'Kue red velvet yang menggoda dengan cream cheese lezat.', price: 80000, category: 'Bolu', thumbnail: 'https://images.unsplash.com/photo-1616541823729-00fe0aacd32c?auto=format&fit=crop&q=80&w=200'),
        Product(id: 6, title: 'Kue Tart Ulang Tahun', description: 'Kue tart spesial untuk merayakan hari ulang tahun.', price: 150000, category: 'Tart', thumbnail: 'https://images.unsplash.com/photo-1562777717-b6aff3af13a4?auto=format&fit=crop&q=80&w=200'),
      ];
      
      productList.value = cakes;

      var categories = productList.map((e) => e.category).toSet().toList();
      categories.insert(0, 'Semua');
      categoryList.value = categories;
      selectedCategory.value = 'Semua';
    } finally {
      isLoading(false);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  List<Product> get filteredProducts {
    if (selectedCategory.value == 'All') {
      return productList;
    }
    return productList.where((p) => p.category == selectedCategory.value).toList();
  }
}
