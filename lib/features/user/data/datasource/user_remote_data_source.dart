import 'package:dio/dio.dart';
import 'package:riverpod_clean_artirtecture/core/error/exceptions.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel> getUser(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl({required this.dio});

  @override
  Future<UserModel> getUser(int id) async {
    final response = await dio.get('users/$id');

    if (response.statusCode == 200) {
      return UserModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
