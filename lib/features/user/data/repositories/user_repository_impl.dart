import 'package:dartz/dartz.dart';
import 'package:riverpod_clean_artirtecture/core/error/exceptions.dart';
import 'package:riverpod_clean_artirtecture/core/error/failure.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/datasource/user_remote_data_source.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/models/user_model.dart';
import 'package:riverpod_clean_artirtecture/features/user/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserModel>> getUser(int id) async {
    try {
      final result = await remoteDataSource.getUser(id);
      return Right(result);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
