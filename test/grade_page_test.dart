import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_grade/main.dart';

void main() {
  group('screen (Steps 3-5)', () {
    testWidgets('shows student grades and average', (tester) async {
      await tester.pumpWidget(const GradeApp());

      expect(find.textContaining('Average: 71.3 · B'), findsOneWidget);
      expect(find.byType(ResultCard), findsNWidgets(3));
    });

    testWidgets('vertical layout stacked cards', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const GradeApp());

      final a = tester.getTopLeft(find.byType(ResultCard).at(0));
      final b = tester.getTopLeft(find.byType(ResultCard).at(1));

      expect(b.dy, greaterThan(a.dy));
    });

    testWidgets('horizontal layout row cards', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(const GradeApp());

      final a = tester.getTopLeft(find.byType(ResultCard).at(0));
      final b = tester.getTopLeft(find.byType(ResultCard).at(1));

      expect(b.dx, greaterThan(a.dx));
    });
  });
}