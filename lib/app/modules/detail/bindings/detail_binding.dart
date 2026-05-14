import 'package:get/get.dart';

import '../../../data/providers/news_provider.dart';
import '../controllers/detail_controller.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailController>(
      () => DetailController(provider: NewsProvider()),
    );
  }
}
