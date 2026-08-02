import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';

abstract class ApiNetworkService {
  Future<LoginResponse> login(LoginRequest req);
}