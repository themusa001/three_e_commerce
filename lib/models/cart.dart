import 'package:flutter/material.dart';
import 'package:three_e_commerce/models/collection.dart';

class Cart extends ChangeNotifier {
  List<Collection> softCollection = [
    Collection(
      name: 'Black Shoe',
      imagePath: 'assets/images/blackshoe.jpg',
      price: '4000',
      description: 'The best color that matches all outfits',
    ),
    Collection(
      name: 'Footwear',
      imagePath: 'assets/images/footwear.jpg',
      price: '7000',
      description: 'The best color that matches all outfits',
    ),
    Collection(
      name: 'Heels',
      imagePath: 'assets/images/heels.jpg',
      price: '9000',
      description: 'The best color that matches all outfits',
    ),
    Collection(
      name: 'palm',
      imagePath: 'assets/images/palm.jpg',
      price: '11000',
      description: 'The best color that matches all outfits',
    ),
    Collection(
      name: 'WristWatch',
      imagePath: 'assets/images/wrist1.jpg',
      price: '35000',
      description: 'The best color that matches all outfits',
    ),
    Collection(
      name: 'WristWatch',
      imagePath: 'assets/images/wrist2.jpg',
      price: '40000',
      description: 'The best color that matches all outfits',
    ),
  ];

  // list of items in user cart
  List<Collection> userCart = [];

  // get list of collections for sale
  List<Collection> getCollectionList() {
    return softCollection;
  }

  // get cart
  List<Collection> getUserCart() {
    return userCart;
  }

  // add items to cart
  void addItemToCart(Collection collections) {
    userCart.add(collections);
    notifyListeners();
  }

  // remove item from the cart
  void removeItemFromCart(Collection collections) {
    userCart.remove(collections);
    notifyListeners();
  }
}
