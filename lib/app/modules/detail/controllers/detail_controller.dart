import 'package:get/get.dart';

import '../../../data/providers/news_provider.dart';
import '../../../models/item_model.dart';

class DetailController extends GetxController {
  final NewsProvider provider;
  DetailController({required this.provider});

  final item = Rxn<ItemModel>();
  final comments = <ItemModel>[].obs;
  final isLoading = true.obs;
  final isCommentsLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadItem(Get.arguments);
  }

  void loadItem(int id) async {
    try {
      isLoading(true);
      item.value = await provider.fetchItem(id);

      if (item.value?.kids != null && item.value!.kids!.isNotEmpty) {
        fetchComments(item.value!.kids!);
      }
    } finally {
      isLoading(false);
    }
  }

  void fetchComments(List<int> ids) async {
    isCommentsLoading(true);
    final results = await Future.wait(
      ids.map((id) => provider.fetchItem(id)).toList(),
    );
    comments.assignAll(results.whereType<ItemModel>().toList());

    isCommentsLoading(false);
  }
}
