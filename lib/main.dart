import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:hacker_news/app/data/providers/news_provider.dart';

import 'app/routes/app_pages.dart';

void main() {
  Get.put(NewsProvider());
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
