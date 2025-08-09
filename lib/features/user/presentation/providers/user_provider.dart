import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod_clean_artirtecture/core/network/dio_client.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/datasource/user_remote_data_source.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/models/user_model.dart';
import 'package:riverpod_clean_artirtecture/features/user/data/repositories/user_repository_impl.dart';
import 'package:riverpod_clean_artirtecture/features/user/domain/usecases/get_user.dart';

part 'user_provider.g.dart';

@riverpod
Future<UserModel> getUser(GetUserRef ref, int id) async {
  final dio = DioClient().dio;
  final remoteDataSource = UserRemoteDataSourceImpl(dio: dio);
  final repository = UserRepositoryImpl(remoteDataSource: remoteDataSource);
  final usecase = GetUser(repository);

  final result = await usecase(Params(id));

  return result.fold(
    (failure) => throw Exception('Failed to load user'),
    (user) => user,
  );
}
