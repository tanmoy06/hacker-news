import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../widgets/comment.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6EF),
      appBar: AppBar(
        title: const Text('Story Details'),
        backgroundColor: Color(0xFFF6F6EF),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final story = controller.item.value;
        if (story == null) return const Center(child: Text("Not found"));

        return CustomScrollView(
          slivers: [
            // 1. Story Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title ?? "No Title",
                      style: Get.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text("By ${story.by} • ${story.score} points"),
                    const Divider(height: 30),
                    const Text(
                      "Comments",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            controller.isCommentsLoading.value && controller.comments.isEmpty
                ? const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final comment = controller.comments[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CommentTile(comment: comment),
                      );
                    }, childCount: controller.comments.length),
                  ),
          ],
        );
      }),
    );
  }
}
