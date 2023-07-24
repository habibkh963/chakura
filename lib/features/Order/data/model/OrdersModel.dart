import '../../Domain/entities/Orders.dart';
import 'dart:convert';

class OrdersModel extends Orders {
  OrdersModel(
      {super.id,
      required super.fullName,
      required super.address,
      required super.phoneNumber,
      required super.products,
      required super.total});

  factory OrdersModel.fromJson(Map<String, dynamic> json, String id) {
    List<Products> a = [];
    return OrdersModel(
        id: id,
        fullName: json['fullName'],
        address: json['address'],
        phoneNumber: json['phoneNumber'],
        products: [],
        total: json['total']);
  }
}

class Products {
  String? id;
  String? name;
  int? price;
  int? quantity;
  List a = [1, 2, 3];

  Products({this.id, this.name, this.price, this.quantity});

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['quantity'] = this.quantity;
    return data;
  }
}
