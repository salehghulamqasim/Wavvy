import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wavy_app/data_layer/auth_data_layer.dart';
import 'package:wavy_app/data_layer/comment_data_layer.dart';

final getIt = GetIt.instance;

Future<void> setup() async {
  await GetStorage.init();

  getIt.registerSingleton<AuthDataLayer>(AuthDataLayer());
  getIt.registerSingleton<CommentDataLayer>(CommentDataLayer());
}
