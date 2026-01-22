# park_client_dart_dio.api.PetApi

## Load the API package
```dart
import 'package:park_client_dart_dio/api.dart';
```

All URIs are relative to *http://petstore.swagger.io/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createPet**](PetApi.md#createpet) | **POST** /pets | Create a pet
[**deletePet**](PetApi.md#deletepet) | **DELETE** /pets/{petId} | Delete a pet
[**getPetById**](PetApi.md#getpetbyid) | **GET** /pets/{petId} | Get a specific pet
[**listPets**](PetApi.md#listpets) | **GET** /pets | List all pets
[**updatePet**](PetApi.md#updatepet) | **PUT** /pets/{petId} | Update a pet


# **createPet**
> Pet createPet(body)

Create a pet

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getPetApi();
final Pet body = ; // Pet | 

try {
    final response = api.createPet(body);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PetApi->createPet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Pet**|  | 

### Return type

[**Pet**](Pet.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deletePet**
> deletePet(petId)

Delete a pet

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getPetApi();
final String petId = petId_example; // String | The id of the pet to delete

try {
    api.deletePet(petId);
} catch on DioException (e) {
    print('Exception when calling PetApi->deletePet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **petId** | **String**| The id of the pet to delete | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getPetById**
> Pet getPetById(petId)

Get a specific pet

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getPetApi();
final String petId = petId_example; // String | The id of the pet to retrieve

try {
    final response = api.getPetById(petId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PetApi->getPetById: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **petId** | **String**| The id of the pet to retrieve | 

### Return type

[**Pet**](Pet.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listPets**
> BuiltList<Pet> listPets(limit)

List all pets

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getPetApi();
final int limit = 56; // int | How many items to return at one time (max 100)

try {
    final response = api.listPets(limit);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PetApi->listPets: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many items to return at one time (max 100) | [optional] 

### Return type

[**BuiltList&lt;Pet&gt;**](Pet.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updatePet**
> Pet updatePet(petId, body)

Update a pet

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getPetApi();
final String petId = petId_example; // String | The id of the pet to update
final Pet body = ; // Pet | 

try {
    final response = api.updatePet(petId, body);
    print(response);
} catch on DioException (e) {
    print('Exception when calling PetApi->updatePet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **petId** | **String**| The id of the pet to update | 
 **body** | **Pet**|  | 

### Return type

[**Pet**](Pet.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

