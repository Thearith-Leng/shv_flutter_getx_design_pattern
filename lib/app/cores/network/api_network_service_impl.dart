import 'dart:convert';

import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/constants/constant_uri.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/LoginResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RefreshTokenRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterRequest.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/auth/RegisterResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/network/api_network_service.dart';
import 'package:http/http.dart' as httpClient;
import 'package:shv_flutter_getx_design_pattern/app/data/access_token.dart';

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

  @override
  Future<RegisterResponse> register(RegisterRequest req) async {
    RegisterResponse registerResponse = RegisterResponse();
    var url = Uri.parse(ConstantUri.registerPath);
    var response = await httpClient.post(
      url, body: jsonEncode(req.toJson()),headers: headers
    );

    if(response.statusCode == 200 || response.statusCode == 201){
      registerResponse = RegisterResponse.fromJson(jsonDecode(response.body));
    }

    return registerResponse;

  }

  @override
  Future<bool> refreshToken() async {
    LoginResponse loginResponse = LoginResponse();
    //Url
    var url = Uri.parse(ConstantUri.refreshPath);
    //Call to api
    var response = await httpClient.post(
      url,
      body: jsonEncode(
        RefreshTokenRequest(refreshToken: AccessToken.getRefreshToken()),
      ),
      headers: headers,
    );
    //Check condition status code
    if (response.statusCode == 401) {
      AccessToken.removeToken();
      Get.offNamed("/login");
      return false;
    }
    //Mapping Response
    if (response.statusCode == 200) {
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
      AccessToken.saveToken(
        token: loginResponse.accessToken,
        refresh: loginResponse.refreshToken,
        username: loginResponse.user?.username,
      );
    }
    return true;
  }

  @override
  Future get(String url) async {
    dynamic responseBody;
    //Url
    var url = Uri.parse(ConstantUri.refreshPath);
    //Call to api
    headers["Authorization"] = "Bearer ${AccessToken.getToken()}";
    var response = await httpClient.get(url, headers: headers);
    if (response.statusCode == 200) {
      responseBody = response.body;
    }
    if (response.statusCode == 401) {
      if (await refreshToken() == true) {
        headers["Authorization"] = "Bearer ${AccessToken.getToken()}";
        var retryResponse = await httpClient.get(url, headers: headers);
        if (response.statusCode == 200) {
          responseBody = retryResponse.body;
        }
      }
    }
    return responseBody;
  }

}
