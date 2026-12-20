import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paint_track/app.dart';
import 'package:paint_track/core/localization/locale_provider.dart';

void main() {
  testWidgets('renders Login screen in English and switches to Kannada', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const PaintTrackApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('PaintTrack'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    container.read(localeProvider.notifier).setLanguageCode('kn');
    await tester.pumpAndSettle();

    expect(find.text('ಪೇಂಟ್‌ಟ್ರ್ಯಾಕ್'), findsOneWidget);
    expect(find.text('ಲಾಗಿನ್'), findsOneWidget);
  });
}
