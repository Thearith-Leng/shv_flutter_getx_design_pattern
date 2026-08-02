import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterResponse.dart';

abstract class AuthRepository {
  Future<LoginResponse> login({String? username, String? password});
  Future<RegisterResponse> register(RegisterRequest request);
}