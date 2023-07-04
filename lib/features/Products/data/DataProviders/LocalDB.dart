import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

import 'package:path/path.dart';

import '../../Domain/entities/Product.dart';
import '../Model/ProductModel.dart';

class LocalDB {
  static LocalDB instance = LocalDB();
  Future<Box> openFavoritesBox() async {
    Box box = await Hive.openBox<Product>('Favorites');
    return box;
  }

  Future<Box> opencartsBox() async {
    Box box = await Hive.openBox<Product>('Carts');

    return box;
  }

  Box getFavoritesBox() => Hive.box<Product>('Favorites');
  bool getFavoritesFavoritesStatus(dynamic id) =>
      Hive.box<Product>('Favorites').get(id) != null ? true : false;
  Box getCartsBox() => Hive.box<Product>('Carts');

  List<Product> getProducts(Box box) {
    return box.values.toList() as List<Product>;
  }

  removeProduct(Box box, Product product) async {
    await box.delete(product.id);
  }

  void addProduct(Box box, Product product) async {
    await box.put(product.id, product);
  }
}

// class FavoritesDB implements LocalDB {
//   static FavoritesDB instance = FavoritesDB();
//   static const String boxName = 'favorites';

//   @override
//   openBox() async {
//     Box box = await Hive.openBox<Product>(boxName);
//     return box;
//   }

//   @override
//   Box getBox() => Hive.box<Product>(boxName);
//   @override
//   List<Product> getProducts(Box box) {
//     return box.values.toList() as List<Product>;
//   }

//   @override
//   removeProduct(Box box, Product product) async {
//     await box.delete(product.id);
//   }

//   @override
//   addProduct(Box box, Product product) async {
//     await box.put(product.id, product);
//   }
// }

// class CartsDB implements LocalDB {
//   static CartsDB instance = CartsDB();
//   static const String boxName = 'carts';

//   @override
//   openBox() async {
//     Box box = await Hive.openBox<Product>(boxName);
//     return box;
//   }

//   @override
//   Box getBox() => Hive.box<Product>(boxName);
//   @override
//   List<Product> getProducts(Box box) {
//     return box.values.toList() as List<Product>;
//   }

//   @override
//   removeProduct(Box box, Product product) async {
//     await box.delete(product.id);
//   }

//   @override
//   addProduct(Box box, Product product) async {
//     await box.put(product.id, product);
//   }
// }
