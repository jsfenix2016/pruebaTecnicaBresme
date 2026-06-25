import 'package:hive_ce/hive.dart';

import 'package:prueba_tecnica/models/cart_item.dart';

class CartData {
  static const String boxName = 'cart_box';

  Future<List<CartItemHive>> getCartItems() async {
    final Box<CartItemHive> box = await Hive.openBox<CartItemHive>(boxName);
    return box.values.toList();
  }

  Future<void> addItem(CartItemHive item) async {
    final Box<CartItemHive> box = await Hive.openBox<CartItemHive>(boxName);
    await box.add(item);
  }

  Future<void> updateItem(int index, CartItemHive item) async {
    final Box<CartItemHive> box = await Hive.openBox<CartItemHive>(boxName);
    await box.putAt(index, item);
  }

  Future<void> removeItem(int index) async {
    final Box<CartItemHive> box = await Hive.openBox<CartItemHive>(boxName);
    await box.deleteAt(index);
  }

  Future<void> clearCart() async {
    final Box<CartItemHive> box = await Hive.openBox<CartItemHive>(boxName);
    await box.clear();
  }
}
