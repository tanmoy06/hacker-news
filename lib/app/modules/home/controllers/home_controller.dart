import 'package:get/get.dart';

import '../../../data/providers/news_provider.dart';
import '../../../models/item_model.dart';

class HomeController extends GetxController {
  final NewsProvider provider = Get.find<NewsProvider>();

  var topIds = <int>[].obs;
  var itemsCache = <int, ItemModel>{}.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    loadTopStories();
    super.onInit();
  }

  void loadTopStories() async {
    try {
      isLoading(true);
      var ids = await provider.fetchTopStories();
      if (ids.isNotEmpty) {
        topIds.assignAll(ids);
      } else {
        Get.snackbar("Error", "No stories found");
      }
    } catch (e) {
      print("Caught error: $e");
      Get.snackbar("Error", "Connection failed");
    } finally {
      isLoading(false);
    }
  }

  Future<ItemModel?> getItemDetails(int id) async {
    if (itemsCache.containsKey(id)) return itemsCache[id];

    var item = await provider.fetchItem(id);
    if (item != null) {
      itemsCache[id] = item;
    }
    return item;
  }
}
