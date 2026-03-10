import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:three_e_commerce/models/cart.dart';
import 'package:three_e_commerce/models/collection.dart';

// ignore: must_be_immutable
class CartItem extends StatefulWidget {
  Collection collection;
  CartItem({super.key, required this.collection});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  // remove item from the cart
  void removeItemFromCart() {
    Provider.of<Cart>(
      context,
      listen: false,
    ).removeItemFromCart(widget.collection);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueGrey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(4),
      child: ListTile(
        leading: Image.asset(widget.collection.imagePath),
        title: Text(widget.collection.name),
        subtitle: Text(widget.collection.price),
        trailing: IconButton(
          onPressed: removeItemFromCart,
          icon: Icon(Icons.delete),
        ),
      ),
    );
  }
}
