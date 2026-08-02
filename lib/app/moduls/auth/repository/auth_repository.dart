import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';

abstract class AuthRepository {
  Future<LoginResponse> login({String? username, String? password});
}