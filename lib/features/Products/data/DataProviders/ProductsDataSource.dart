import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/errors/Exception.dart';
import '../../Domain/entities/Product.dart';
import '../Model/ProductModel.dart';

abstract class ProductREmoteDataSource {
  Future<List<Product>> get_electonics_Product();
  Future<List<Product>> get_fur_Product();
  Future<List<Product>> get_Games_Product();
  Future<Unit> delete_Product(String id);
  Future<Unit> update_Product(Product pro);
  Future<Unit> add_Product(Product pro);
}
/// here is the implementation Of Data Source