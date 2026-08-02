import 'package:get/get.dart';
import 'package:shv_flutter_getx_design_pattern/app/moduls/auth/register/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => RegisterController());
  }

}