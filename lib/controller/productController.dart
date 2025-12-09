import 'package:flutter/material.dart';
import 'package:food_delivery/model/product_model.dart';

class ProductController extends ChangeNotifier {
  // قائمة المنتجات كلها
  List<ProductModel> products = [];

  // المنتج اللي المستخدم اختاره للصفحة الثانية
  ProductModel? selectedProduct;

  // تحديد المنتج المختار
  void selectProduct(ProductModel product) {
    selectedProduct = product;
    notifyListeners();
  }

  // إضافة قائمة منتجات (مثلاً من Firebase أو API)
  void setProducts(List<ProductModel> list) {
    products = list;
    notifyListeners();
  }

  // إرجاع كل المنتجات
  List<ProductModel> getProducts() {
    return products;
  }

  // البحث عن منتج بواسطة id
  ProductModel? getProductById(String id) {
    try {
      return products.firstWhere((prod) => prod.id == id);
    } catch (e) {
      return null;
    }
  }

  // مثال على تحديث منتج محدد
  void updateProduct(ProductModel updatedProduct) {
    int index = products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      products[index] = updatedProduct;
      notifyListeners();
    }
  }
}
