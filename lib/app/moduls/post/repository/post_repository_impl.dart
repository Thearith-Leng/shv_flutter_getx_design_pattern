import 'dart:convert';

import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/constants/constant_uri.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/post/Content.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/post/PostResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/network/api_network_service.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/post/repository/post_repository.dart';

class PostRepositoryImpl extends PostRepository {
  final apiNetworkService = Get.find<ApiNetworkService>();
  Future<List<Content>> getAllPost({
    String? page,
    String? limit,
    String? status,
  }) async {
    List<Content> list = [];
    var responseBody = await apiNetworkService.get(
      "${ConstantUri.listPostPath}?page=${page ?? 0}&size=${limit ?? 10}&status=${status ?? 'ACT'}",
    );
    if (responseBody != null) {
      PostResponse postResponse = PostResponse.fromJson(
        jsonDecode(responseBody),
      );
      if (postResponse.data != null && postResponse.data!.content!.isNotEmpty) {
        list = postResponse.data!.content ?? [];
      }
    }
    return list;
  }
}