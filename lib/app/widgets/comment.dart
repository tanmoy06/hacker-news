import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/item_model.dart';
import '../modules/detail/controllers/detail_controller.dart';

class CommentTile extends StatelessWidget {
  final ItemModel comment;
  final int depth;

  const CommentTile({super.key, required this.comment, this.depth = 0});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetailController>();
    final isExpanded = false.obs;
    final postTime = DateTime.fromMillisecondsSinceEpoch(comment.time * 1000);
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 16.0 * depth,
              top: 4,
              right: 16,
              bottom: 4,
            ),
            child: InkWell(
              onTap: () => isExpanded.toggle(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFFF6F6EF),
                  border: Border(
                    left: BorderSide(
                      color: Colors.grey.shade300,
                      width: depth > 0 ? 2 : 0,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: comment.by ?? "unknown",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange.shade800,
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: " • ${timeago.format(postTime)}",
                                style: TextStyle(
                                  fontWeight: FontWeight.normal,
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        if (comment.kids != null && comment.kids!.isNotEmpty)
                          Icon(
                            isExpanded.value
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            size: 20,
                            color: Colors.grey,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      comment.text?.replaceAll(RegExp(r'<[^>]*>'), '') ?? "",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ),

          if (isExpanded.value && comment.kids != null)
            Column(
              children: comment.kids!.map((kidId) {
                return FutureBuilder<ItemModel?>(
                  future: controller.provider.fetchItem(kidId),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Padding(
                        padding: EdgeInsets.only(left: 16.0 * (depth + 1)),
                        child: const LinearProgressIndicator(minHeight: 1),
                      );
                    }
                    if (snapshot.hasData && snapshot.data != null) {
                      return CommentTile(
                        comment: snapshot.data!,
                        depth: depth + 1,
                      );
                    }
                    return const SizedBox.shrink();
                  },
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}
