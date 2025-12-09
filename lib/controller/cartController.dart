import 'package:flutter/material.dart';
import 'package:food_delivery/model/cart_item.dart';

class Cartcontroller with ChangeNotifier {
  Map<String, CartItemModel> _items = {};

  Map<String, CartItemModel> get items => _items;

  // تعديل addItem لزيادة qty إذا العنصر موجود
  Future<void> addItem(String title, String image, String price) async {
    // نبحث إذا موجود عنصر بنفس العنوان (title) 
    final existingItemKey = _items.keys.firstWhere(
      (key) => _items[key]!.title == title,
      orElse: () => '',
    );

    if (existingItemKey != '') {
      // إذا موجود، نزود الكمية
      _items[existingItemKey]!.qty++;
    } else {
      // إذا مش موجود، نضيف عنصر جديد
      String newId = DateTime.now().millisecondsSinceEpoch.toString();
      _items[newId] = CartItemModel(
        id: newId,
        title: title,
        image: image,
        price: price,
      );
    }

    notifyListeners();
  }

  Future<void> removeItem(String id) async {
    if (_items.containsKey(id) && _items[id]!.qty > 1) {
      _items[id]!.qty--;
    } else {
      _items.remove(id);
    }
    notifyListeners();
  }
}
