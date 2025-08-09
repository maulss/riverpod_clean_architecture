import 'package:dartz/dartz.dart';
import 'package:riverpod_clean_artirtecture/core/error/failure.dart';
import 'package:riverpod_clean_artirtecture/core/usecase/usecase.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/models/user_model.dart';
import 'package:riverpod_clean_artirtecture/features/user/domain/repositories/user_repository.dart';

class GetUser implements UseCase<UserModel, Params> {
  final UserRepository repository;

  GetUser(this.repository);

  @override
  Future<Either<Failure, UserModel>> call(Params params) async {
    return await repository.getUser(params.id);
  }
}

class Params {
  final int id;
  Params(this.id);
}
