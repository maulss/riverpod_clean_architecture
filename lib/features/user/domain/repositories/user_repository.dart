import 'package:dartz/dartz.dart';
import 'package:riverpod_clean_artirtecture/core/error/failure.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/models/user_model.dart';

abstract class UserRepository {
  Future<Either<Failure, UserModel>> getUser(int id);
}
