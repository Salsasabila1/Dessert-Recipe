import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  Future<void> setMobileScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('Sweetly welcome page loads', (WidgetTester tester) async {
    await setMobileScreen(tester);
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome to Sweetly'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('Get Started opens home page', (WidgetTester tester) async {
    await setMobileScreen(tester);
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Recomended'), findsOneWidget);
    expect(find.text('ALL'), findsOneWidget);
  });

  testWidgets('Category buttons filter recipes', (WidgetTester tester) async {
    await setMobileScreen(tester);
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('CHOCOLATE'));
    await tester.pumpAndSettle();

    expect(find.text('Brownies Cokelat'), findsOneWidget);
    expect(find.text('Strawberry Panna Cotta'), findsNothing);

    await tester.tap(find.text('MILK'));
    await tester.pumpAndSettle();

    expect(find.text('Strawberry Panna Cotta'), findsOneWidget);
    expect(find.text('Strawberry Sando'), findsOneWidget);

    await tester.tap(find.text('CHEESE'));
    await tester.pumpAndSettle();

    expect(find.text('Blueberry Cheesecake'), findsOneWidget);
    expect(find.text('Brownies Cokelat'), findsNothing);
  });
}
