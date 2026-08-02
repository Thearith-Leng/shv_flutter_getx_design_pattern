import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/network/api_network_service.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/auth/repository/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {

  final apiNetworkService = Get.find<ApiNetworkService>();

  @override
  Future<LoginResponse> login({String? username, String? password}) async {
    LoginRequest request = LoginRequest(
      phoneNumber: username,
      password: password
    );
    return await apiNetworkService.login(request);
  }

  @override
  Future<RegisterResponse> register(RegisterRequest request) async {
    return await apiNetworkService.register(request);
  }
}