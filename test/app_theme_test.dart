import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mawidi_mobile/main.dart';

void main() {
  testWidgets('App theme builds and defines font sizes', (tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    late MaterialApp app;
    await tester.pumpWidget(
      Builder(
        builder: (context) {
          app = const MyApp().build(context) as MaterialApp;
          return const SizedBox();
        },
      ),
    );

    expect(app.theme!.textTheme.bodyMedium!.fontSize, closeTo(14 * 1.08, 0.01));
  });
}
