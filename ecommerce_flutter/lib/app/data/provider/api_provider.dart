import 'package:dio/dio.dart';
import 'package:ecommerce_flutter/app/constant/constant_dart.dart';
import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';

import '../../services/Storage_service.dart';
import '../model/address_req.model.dart';
class APIprovider {
  final dio = Dio(
    BaseOptions(
      baseUrl: kBaseUrlAndroid,
      contentType: 'application/json',
      responseType: ResponseType.json,
      validateStatus: (status) {
        return status! < 500;
      },
    ),
  );

  Future<Response> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      return await dio.post(
        '/register',
        data: {'name': name, 'email': email, 'password': password},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await dio.post(
        '/login',
        data: {'email': email, 'password': password},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );
    } catch (e) {
      rethrow;
    }
  }
  Future<Response> getProducts() async {
    try{
      return await dio.get('/products',
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        }
      ));
    }catch(e){
      rethrow;
    }
  }
  Future<Response> getAddresses() async {
    try{
      return await dio.get('/addresses',
          options: Options(
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json',
                'Authorization': 'Bearer ${ await StorageService.read(key: 'token')}'

              }));

    }catch(e){
      rethrow;
    }
  }

//logout
Future<Response> logout() async {
    try{
      return await dio.post('/logout',
          options: Options(

            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
              'Authorization': 'Bearer ${ await StorageService.read(key: 'token')}'
            }
          ));
    }catch(e){
      rethrow;
    }
}
Future<Response> addAddress({required AddressRequest address}) async{
    try{
      return await dio.post('/addresses',
        data: address.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer ${ await StorageService.read(key: 'token')}'
          }
        )
       );
    }catch(e){
      rethrow;
    }
}

}
