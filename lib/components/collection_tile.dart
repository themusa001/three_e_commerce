import 'package:flutter/material.dart';
import 'package:three_e_commerce/models/collection.dart';

// ignore: must_be_immutable
class CollectionTile extends StatelessWidget {
  void Function()? onTap;
  Collection collection;
  CollectionTile({super.key, required this.collection, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // collection pic
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(collection.imagePath, fit: BoxFit.cover),
              ),
            ),
            // description
            Text(
              collection.description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            // price + details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // collection name
                    Text(collection.name, style: TextStyle(fontSize: 24)),

                    const SizedBox(height: 5),
                    // price
                    Text(
                      '\$' + collection.price,
                      style: TextStyle(color: Colors.blueGrey[600]),
                    ),
                  ],
                ),
                const SizedBox(width: 70),
                // plus button
                InkWell(
                  onTap: onTap,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
