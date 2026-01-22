import 'package:test/test.dart';
import 'package:park_client_dart_dio/park_client_dart_dio.dart';


/// tests for PetApi
void main() {
  final instance = ParkClientDartDio().getPetApi();

  group(PetApi, () {
    // Create a pet
    //
    //Future<Pet> createPet(Pet body) async
    test('test createPet', () async {
      // TODO
    });

    // Delete a pet
    //
    //Future deletePet(String petId) async
    test('test deletePet', () async {
      // TODO
    });

    // Get a specific pet
    //
    //Future<Pet> getPetById(String petId) async
    test('test getPetById', () async {
      // TODO
    });

    // List all pets
    //
    //Future<BuiltList<Pet>> listPets({ int limit }) async
    test('test listPets', () async {
      // TODO
    });

    // Update a pet
    //
    //Future<Pet> updatePet(String petId, Pet body) async
    test('test updatePet', () async {
      // TODO
    });

  });
}
