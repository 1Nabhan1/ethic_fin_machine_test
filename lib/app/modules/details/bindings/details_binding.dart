import 'package:get/get.dart';
import '../controllers/details_controller.dart';
import '../../../data/services/api_service.dart';

class DetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailsController>(
      () => DetailsController(apiService: Get.find<ApiService>()),
    );
  }
}
