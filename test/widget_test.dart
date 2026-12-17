import 'package:counter_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Helper untuk membaca teks nilai counter dan badge klasifikasi secara spesifik.
  String readCounterText(WidgetTester tester) {
    final textWidget = tester.widget<Text>(
      find.byKey(const Key('counter_value_text')),
    );
    return textWidget.data ?? '';
  }

  String readClassificationText(WidgetTester tester) {
    final textWidget = tester.widget<Text>(
      find.byKey(const Key('classification_text')),
    );
    return textWidget.data ?? '';
  }

  group('Android Counter App - Pengujian Fitur Utama', () {
    testWidgets(
      'Test Case 1-7: Alur lengkap Initial, Increment, Decrement (termasuk negatif), dan Reset',
      (WidgetTester tester) async {
        await tester.pumpWidget(const CounterApp());

        final incrementButton = find.byKey(const Key('increment_button'));
        final decrementButton = find.byKey(const Key('decrement_button'));
        final resetButton = find.byKey(const Key('reset_button'));

        // Test Case 1: Nilai awal 0 dan status GENAP.
        expect(find.text('Current Count'), findsOneWidget);
        expect(readCounterText(tester), '0');
        expect(readClassificationText(tester), 'GENAP');

        // Test Case 2: Tekan Increment 1x -> nilai 1, status GANJIL.
        await tester.tap(incrementButton);
        await tester.pump();
        expect(readCounterText(tester), '1');
        expect(readClassificationText(tester), 'GANJIL');

        // Test Case 3: Tekan Increment 1x lagi -> nilai 2, status GENAP.
        await tester.tap(incrementButton);
        await tester.pump();
        expect(readCounterText(tester), '2');
        expect(readClassificationText(tester), 'GENAP');

        // Test Case 4: Tekan Decrement 1x -> nilai 1, status GANJIL.
        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '1');
        expect(readClassificationText(tester), 'GANJIL');

        // Test Case 5: Tekan Decrement 2x dari nilai 1 -> nilai -1, status GANJIL.
        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '0');
        expect(readClassificationText(tester), 'GENAP');

        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '-1');
        expect(readClassificationText(tester), 'GANJIL');

        // Test Case 6: Tekan Increment 3x dari nilai -1 -> nilai 2, status GENAP.
        for (int i = 0; i < 3; i++) {
          await tester.tap(incrementButton);
          await tester.pump();
        }
        expect(readCounterText(tester), '2');
        expect(readClassificationText(tester), 'GENAP');

        // Test Case 7: Tekan Reset -> kembali ke 0, status GENAP.
        await tester.tap(resetButton);
        await tester.pump();
        expect(readCounterText(tester), '0');
        expect(readClassificationText(tester), 'GENAP');
      },
    );

    testWidgets(
      'Klasifikasi bilangan negatif genap dan ganjil berjalan akurat',
      (WidgetTester tester) async {
        await tester.pumpWidget(const CounterApp());

        final decrementButton = find.byKey(const Key('decrement_button'));
        final resetButton = find.byKey(const Key('reset_button'));

        // Uji -1 (GANJIL), -2 (GENAP), -3 (GANJIL), -4 (GENAP).
        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '-1');
        expect(readClassificationText(tester), 'GANJIL');

        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '-2');
        expect(readClassificationText(tester), 'GENAP');

        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '-3');
        expect(readClassificationText(tester), 'GANJIL');

        await tester.tap(decrementButton);
        await tester.pump();
        expect(readCounterText(tester), '-4');
        expect(readClassificationText(tester), 'GENAP');

        // Reset dari nilai negatif kembali ke 0 (GENAP).
        await tester.tap(resetButton);
        await tester.pump();
        expect(readCounterText(tester), '0');
        expect(readClassificationText(tester), 'GENAP');
      },
    );

    testWidgets(
      'Test Case 8: Tekanan tombol berulang kali tidak menyebabkan crash atau error',
      (WidgetTester tester) async {
        await tester.pumpWidget(const CounterApp());

        final incrementButton = find.byKey(const Key('increment_button'));
        final decrementButton = find.byKey(const Key('decrement_button'));
        final resetButton = find.byKey(const Key('reset_button'));

        // Tekan Increment 35 kali berturut-turut.
        for (int i = 0; i < 35; i++) {
          await tester.tap(incrementButton);
          await tester.pump();
        }
        expect(readCounterText(tester), '35');
        expect(readClassificationText(tester), 'GANJIL');

        // Tekan Decrement 60 kali berturut-turut (menjadi -25).
        for (int i = 0; i < 60; i++) {
          await tester.tap(decrementButton);
          await tester.pump();
        }
        expect(readCounterText(tester), '-25');
        expect(readClassificationText(tester), 'GANJIL');

        // Tekan Reset beberapa kali berturut-turut.
        for (int i = 0; i < 5; i++) {
          await tester.tap(resetButton);
          await tester.pump();
        }
        expect(readCounterText(tester), '0');
        expect(readClassificationText(tester), 'GENAP');
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Layout responsif tanpa overflow pada layar kecil dan mode landscape',
      (WidgetTester tester) async {
        // Uji layar Android ukuran kecil (320x568) dan landscape (800x360).
        for (final size in [const Size(320, 568), const Size(800, 360)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;

          await tester.pumpWidget(const CounterApp());
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.text('Current Count'), findsOneWidget);
        }

        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
      },
    );
  });
}
