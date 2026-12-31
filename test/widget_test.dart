import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lab08/main.dart';

import 'capture.dart';

void main() {
  testWidgets('Вхід, реєстрація і відновлення пароля', (t) async {
    await mount(t, const AccessApp());
    for (final i in [0, 1, 2]) {
      if (i > 0) {
        await press(
          t,
          find.text(i == 1 ? 'Створити акаунт' : 'Забули пароль?'),
        );
      }
      expect(find.byType(TextField), findsNWidgets([2, 3, 1][i]));

      await press(t, find.byType(ElevatedButton));
      expect(find.text('Заповніть поле'), findsNWidgets([2, 3, 1][i]));
      await snap(t, '08_$i');
      if (i == 1) await t.enterText(find.byKey(const ValueKey('name')), 'Іван');
      await t.enterText(
        find.byKey(const ValueKey('email')),
        'demo@example.org',
      );
      if (i != 2) {
        await t.enterText(find.byKey(const ValueKey('password')), 'test123');
      }
      await press(t, find.byType(ElevatedButton));
      expect(find.byType(AlertDialog), findsOneWidget);
      await press(t, find.text('Гаразд'));
      if (i > 0) await press(t, find.text('Повернутися до входу'));
    }
  });
}
