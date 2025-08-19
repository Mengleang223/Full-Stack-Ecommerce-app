import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class StorageService  extends GetxService{
  static final  FlutterSecureStorage _strong = FlutterSecureStorage();

  static  Future<void>write({required String key,required String value})async{
    await _strong.write(key: key, value: value);

  }
  static Future<String> read({required String key})async{
    return await _strong.read(key: key)??'';
  }
  static Future<void>delete({required String key})async{
    await _strong.delete(key: key);

  }

}