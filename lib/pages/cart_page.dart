import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:three_e_commerce/components/cart_item.dart';
import 'package:three_e_commerce/models/cart.dart';
import 'package:three_e_commerce/models/collection.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Cart', style: TextStyle(fontSize: 24)),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: value.getUserCart().length,
                itemBuilder: (context, index) {
                  // get individual collection
                  Collection individualCollection = value.getUserCart()[index];
                  // return the cart item
                  return CartItem(collection: individualCollection);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
