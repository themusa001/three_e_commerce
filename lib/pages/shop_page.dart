import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:three_e_commerce/components/collection_tile.dart';
import 'package:three_e_commerce/models/cart.dart';
import 'package:three_e_commerce/models/collection.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  // add collection to cart
  void addCollectionToCart(Collection collections) {
    Provider.of<Cart>(context, listen: false).addItemToCart(collections);

    // alert the user, collection successfully added
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Successfully added'),
        content: Text('Check your cart'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blueGrey[600],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('search', style: TextStyle(color: Colors.white)),
                  Icon(Icons.search, color: Colors.white),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                'We all start the journey — some simply travel farther',
                style: TextStyle(color: Colors.blueGrey[600], fontSize: 12),
              ),
            ),
            // hot picks
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("Hot picks🔥", style: TextStyle(fontSize: 24)),

                Text("sell all", style: TextStyle(fontSize: 14)),
              ],
            ),

            const SizedBox(height: 10),

            // list of scollection for sale
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: value.getCollectionList().length,
                itemBuilder: (context, index) {
                  //  create a collection
                  Collection collection = value.getCollectionList()[index];

                  // return the shoe
                  return CollectionTile(
                    collection: collection,
                    onTap: () => addCollectionToCart(collection),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25, right: 25, top: 25),
              child: Divider(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
