import 'dart:convert';

import 'package:shv_flutter_getx_design_pattern/app/cores/constants/constant_uri.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/network/api_network_service.dart';
import 'package:http/http.dart' as httpClient;

class ApiNetworkServiceImpl extends ApiNetworkService {
  var headers = {"Content-Type": "application/json"};

  @override
  Future<LoginResponse> login(LoginRequest req) async {
    LoginResponse loginResponse = LoginResponse();
    //Url
    var url = Uri.parse(ConstantUri.loginPath);
    //Call to api
    var response = await httpClient.post(
      url,
      body: jsonEncode(req.toJson()),
      headers: headers,
    );
    //Check condition status code
    if (response.statusCode == 401) {
      return loginResponse;
    }
    //Mapping Response
    if (response.statusCode == 200) {
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
    }
    return loginResponse;
  }
}
