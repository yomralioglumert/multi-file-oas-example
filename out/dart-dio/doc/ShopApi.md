# park_client_dart_dio.api.ShopApi

## Load the API package
```dart
import 'package:park_client_dart_dio/api.dart';
```

All URIs are relative to *http://petstore.swagger.io/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createShop**](ShopApi.md#createshop) | **POST** /shops | Create a shop
[**deleteShop**](ShopApi.md#deleteshop) | **DELETE** /shops/{shopId} | Delete a shop
[**getShopById**](ShopApi.md#getshopbyid) | **GET** /shops/{shopId} | Get a specific shop
[**listShops**](ShopApi.md#listshops) | **GET** /shops | List all shops
[**updateShop**](ShopApi.md#updateshop) | **PUT** /shops/{shopId} | Update a shop


# **createShop**
> Shop createShop(body)

Create a shop

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getShopApi();
final Shop body = ; // Shop | 

try {
    final response = api.createShop(body);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ShopApi->createShop: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | **Shop**|  | 

### Return type

[**Shop**](Shop.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteShop**
> deleteShop(shopId)

Delete a shop

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getShopApi();
final String shopId = shopId_example; // String | The id of the shop to delete

try {
    api.deleteShop(shopId);
} catch on DioException (e) {
    print('Exception when calling ShopApi->deleteShop: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **shopId** | **String**| The id of the shop to delete | 

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getShopById**
> Shop getShopById(shopId)

Get a specific shop

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getShopApi();
final String shopId = shopId_example; // String | The id of the shop to retrieve

try {
    final response = api.getShopById(shopId);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ShopApi->getShopById: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **shopId** | **String**| The id of the shop to retrieve | 

### Return type

[**Shop**](Shop.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listShops**
> BuiltList<Shop> listShops(limit)

List all shops

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getShopApi();
final int limit = 56; // int | How many items to return at one time (max 100)

try {
    final response = api.listShops(limit);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ShopApi->listShops: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **int**| How many items to return at one time (max 100) | [optional] 

### Return type

[**BuiltList&lt;Shop&gt;**](Shop.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateShop**
> Shop updateShop(shopId, body)

Update a shop

### Example
```dart
import 'package:park_client_dart_dio/api.dart';

final api = ParkClientDartDio().getShopApi();
final String shopId = shopId_example; // String | The id of the shop to update
final Shop body = ; // Shop | 

try {
    final response = api.updateShop(shopId, body);
    print(response);
} catch on DioException (e) {
    print('Exception when calling ShopApi->updateShop: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **shopId** | **String**| The id of the shop to update | 
 **body** | **Shop**|  | 

### Return type

[**Shop**](Shop.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

