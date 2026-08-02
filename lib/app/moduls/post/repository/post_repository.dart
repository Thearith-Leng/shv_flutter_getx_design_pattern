import 'dart:convert';

import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/constants/constant_uri.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/post/Content.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/models/post/PostResponse.dart';
import 'package:shv_flutter_getx_design_pattern/app/cores/network/api_network_service.dart';

abstract class PostRepository {
  Future<List<Content>> getAllPost({
    String? page,
    String? limit,
    String? status,
  });
}
