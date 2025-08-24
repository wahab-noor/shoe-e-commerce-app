
import 'package:flutter/cupertino.dart';

class FavShoeModel{
  final String imagePath;
  final String shoeName;
  final double shoePrice;
  bool isFavourite;

  FavShoeModel({
    required this.imagePath,
    required this.shoeName,
    required this.shoePrice,
    this.isFavourite = false,
});
}

class FavouriteShoe with ChangeNotifier {
  List<FavShoeModel> fullListOfShoe = [
    FavShoeModel(imagePath: 'images/shoe_1.png', shoeName: 'Nike Jordan', shoePrice: 65.90,isFavourite: false),
    FavShoeModel(imagePath: 'images/nike1.png', shoeName: 'Nike Max', shoePrice: 65.90,isFavourite: false),
    FavShoeModel(imagePath: 'images/nike2.png', shoeName: 'Nike Air Max', shoePrice: 56.80,isFavourite: false),
    FavShoeModel(imagePath: 'images/shoe_2.png', shoeName: 'Nike Club Max', shoePrice: 45.60,isFavourite: false),
    FavShoeModel(imagePath: 'images/nike6.png', shoeName: 'Nike Crown Club', shoePrice: 37.30,isFavourite: false),
    FavShoeModel(imagePath: 'images/nike5.png', shoeName: 'Nike Air Force', shoePrice: 70.50,isFavourite: false),
  ];

  final List<FavShoeModel> _listOfFavShoe = [];

  List<FavShoeModel> get listOfFavShoe => _listOfFavShoe;

  void addOrRemoveShoe(FavShoeModel shoe) {
    if(_listOfFavShoe.contains(shoe)) {
      _listOfFavShoe.remove(shoe);
      shoe.isFavourite = false;
    } else {
      _listOfFavShoe.add(shoe);
      shoe.isFavourite = true;
    }
    notifyListeners();
  }

  void toggleFavourite(FavShoeModel shoe) {
      shoe.isFavourite = !shoe.isFavourite;
      notifyListeners();
  }
}
