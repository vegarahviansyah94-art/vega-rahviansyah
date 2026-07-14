import 'package:get/get.dart';
import '../home/product_model.dart';
import '../../core/database/database_helper.dart';

class CartController extends GetxController {
  var cartItems = <Product>[].obs;

  @override
  void onInit() {
    fetchCart();
    super.onInit();
  }

  Future<void> fetchCart() async {
    if (GetPlatform.isWeb) return;
    final items = await DatabaseHelper.instance.getCartItems();
    cartItems.value = items;
  }

  Future<void> addToCart(Product product) async {
    if (!GetPlatform.isWeb) {
      await DatabaseHelper.instance.insertCartItem(product);
    }
    cartItems.add(product);
    Get.snackbar('Sukses', '${product.title} ditambahkan ke keranjang',
        snackPosition: SnackPosition.TOP);
  }

  Future<void> removeFromCart(Product product) async {
    if (!GetPlatform.isWeb) {
      await DatabaseHelper.instance.deleteCartItemByProductId(product.id);
      await fetchCart();
    } else {
      cartItems.remove(product);
    }
  }

  Future<void> checkout() async {
    if (cartItems.isEmpty) return;
    
    if (!GetPlatform.isWeb) {
      await DatabaseHelper.instance.clearCart();
    }
    cartItems.clear();
    Get.snackbar('Checkout Berhasil', 'Terima kasih telah berbelanja!',
        snackPosition: SnackPosition.BOTTOM);
  }

  double get totalPrice => cartItems.fold(0, (sum, item) => sum + item.price);
}
