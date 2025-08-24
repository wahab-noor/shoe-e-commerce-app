import 'package:flutter/foundation.dart';

class BestSeller {
  final String shoeImagePath;
  final String shoeName;
  final double shoePrice;
  int quantity; // this variable is for showing the quantity of single shoe.

  BestSeller({
    required this.shoeImagePath,
    required this.shoeName,
    required this.shoePrice,
    this.quantity = 1,
  });
}

class Shoe with ChangeNotifier {
  // Shoe catalog
  List<BestSeller> shoeList = [
    BestSeller(shoeImagePath: 'images/shoe2.png', shoeName: 'Nike Air Max', shoePrice: 368.76),
    BestSeller(shoeImagePath: 'images/nike1.png', shoeName: 'Nike Jordan', shoePrice: 369.26),
    BestSeller(shoeImagePath: 'images/nike3.png', shoeName: 'Nike Air Force', shoePrice: 367.26),
    BestSeller(shoeImagePath: 'images/nike5.png', shoeName: 'Nike Club Max', shoePrice: 367.26),
    BestSeller(shoeImagePath: 'images/nike6.png', shoeName: 'Nike Shoe Max', shoePrice: 367.26),
    BestSeller(shoeImagePath: 'images/nike4.png', shoeName: 'Nike Club Force', shoePrice: 367.26),
  ];

  // Cart items
  List<BestSeller> cartList = [];

  //  Add item (check if exists, then increase quantity)
  void addItemToCart(BestSeller shoe) {
    final index = cartList.indexWhere((item) => item.shoeName == shoe.shoeName);
    if (index != -1) {
      cartList[index].quantity++;
    } else {
      cartList.add(BestSeller(
        shoeImagePath: shoe.shoeImagePath,
        shoeName: shoe.shoeName,
        shoePrice: shoe.shoePrice,
        quantity: 1,
      ));
    }
    notifyListeners();
  }

  //  Remove item (decrease quantity or remove if quantity is 1)
  void removeItemFromCart(BestSeller shoe) {
    final index = cartList.indexWhere((item) => item.shoeName == shoe.shoeName);
    if (index != -1) {
      if (cartList[index].quantity > 1) {
        cartList[index].quantity--;
      } else {
        cartList.removeAt(index);
      }
      notifyListeners();
    }
  }

  //  Remove item entirely (trash icon)
  void removeEntireItem(BestSeller shoe) {
    cartList.removeWhere((item) => item.shoeName == shoe.shoeName);
    notifyListeners();
  }

  //  Calculate total price with quantity
  double calculateTotalPrice() {
    double total = 0;
    for (var item in cartList) {
      total += item.shoePrice * item.quantity;
    }
    return total;
  }
}
