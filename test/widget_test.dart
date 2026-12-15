import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobileapp04/activity_detail_screen.dart';
import 'package:mobileapp04/activity_image.dart';
import 'package:mobileapp04/activity_model.dart';
import 'package:mobileapp04/main.dart';

void main() {
  testWidgets('all five activities show their details and images', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(mockActivities, hasLength(5));
    expect(find.text('กิจกรรม'), findsOneWidget);
    expect(find.text('ทักษะ'), findsOneWidget);
    expect(find.text('โปรไฟล์'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(5));

    for (final activity in mockActivities) {
      expect(find.text(activity.title), findsOneWidget);
      expect(find.byIcon(activity.icon), findsOneWidget);
      await tester.tap(find.text(activity.title));
      await tester.pumpAndSettle();

      expect(find.byType(ActivityDetailScreen), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(ActivityDetailScreen),
          matching: find.byIcon(activity.icon),
        ),
        findsOneWidget,
      );
      expect(find.text(activity.title), findsOneWidget);
      expect(find.text('รหัสกิจกรรม: ${activity.id}'), findsOneWidget);
      expect(find.text(activity.description), findsOneWidget);
      expect(find.text('สถานะปัจจุบัน: ${activity.status}'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(ActivityDetailScreen),
          matching: find.byKey(ValueKey(activity.imageAsset)),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('กลับไปหน้ารายการ'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('activity list scroll position is kept when switching tabs', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 320);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    final listFinder = find.byType(ListView);
    await tester.drag(listFinder, const Offset(0, -160));
    await tester.pumpAndSettle();

    final scrollableFinder = find.descendant(
      of: listFinder,
      matching: find.byType(Scrollable),
    );
    final scrollPosition = tester
        .state<ScrollableState>(scrollableFinder)
        .position;
    expect(scrollPosition.pixels, greaterThan(0));

    await tester.tap(find.text('ทักษะ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('กิจกรรม'));
    await tester.pumpAndSettle();

    expect(scrollPosition.pixels, greaterThan(0));
  });

  testWidgets('shows a fallback when an activity image cannot load', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ActivityImage(
            imageAsset: 'assets/images/missing.jpg',
            height: 120,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ไม่สามารถโหลดรูปภาพได้'), findsOneWidget);
  });
}
