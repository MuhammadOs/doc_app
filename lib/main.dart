import 'package:device_preview/device_preview.dart';
import 'package:docdoc/core/routing/app_router.dart';
import 'package:docdoc/doc_app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(DevicePreview(builder: (context) => DocApp(appRouter: AppRouter())));
}