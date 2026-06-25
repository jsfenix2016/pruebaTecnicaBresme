import 'package:hive_ce/hive.dart';

part 'cart_item.g.dart';

@HiveType(typeId: 0)
class CartItemHive {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String description;

  @HiveField(2)
  double price;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  String? imageUrl;

  CartItemHive({
    required this.productId,
    required this.description,
    required this.price,
    required this.quantity,
    this.imageUrl,
  });

  double get subtotal => price * quantity;
}
