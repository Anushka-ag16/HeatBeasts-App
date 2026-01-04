import 'package:get/get.dart';
import 'package:heatbeasts/common/controllers/common_controller.dart';

/// Global app binding that initializes all services and common controllers
/// at app startup. This is called once when the app launches.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Common Controllers - available app-wide
    Get.put<CommonController>(CommonController(), permanent: true);
  }
}
