import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:ethic_fin_mc_test/app/routes/app_pages.dart';
import 'package:ethic_fin_mc_test/app/core/theme/app_theme.dart';
import 'package:ethic_fin_mc_test/app/data/services/api_service.dart';

void main() {
  testWidgets('Search bar presence test', (WidgetTester tester) async {
    // Inject ApiService for testing
    Get.lazyPut<ApiService>(() => ApiService());

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      GetMaterialApp(
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
        theme: AppTheme.light,
      ),
    );

    // Verify that the search bar is present with the correct hint text.
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Search GitHub users...'), findsOneWidget);
  });
}
