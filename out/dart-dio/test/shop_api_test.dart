import 'package:test/test.dart';
import 'package:park_client_dart_dio/park_client_dart_dio.dart';


/// tests for ShopApi
void main() {
  final instance = ParkClientDartDio().getShopApi();

  group(ShopApi, () {
    // Create a shop
    //
    //Future<Shop> createShop(Shop body) async
    test('test createShop', () async {
      // TODO
    });

    // Delete a shop
    //
    //Future deleteShop(String shopId) async
    test('test deleteShop', () async {
      // TODO
    });

    // Get a specific shop
    //
    //Future<Shop> getShopById(String shopId) async
    test('test getShopById', () async {
      // TODO
    });

    // List all shops
    //
    //Future<BuiltList<Shop>> listShops({ int limit }) async
    test('test listShops', () async {
      // TODO
    });

    // Update a shop
    //
    //Future<Shop> updateShop(String shopId, Shop body) async
    test('test updateShop', () async {
      // TODO
    });

  });
}
