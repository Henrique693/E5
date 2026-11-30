import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_qr/main.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  testWidgets('aceita conteúdo com 200 caracteres', (tester) async {
    await tester.pumpWidget(const MeuApp());
    final texto = List.filled(200, 'a').join();

    await tester.enterText(find.byKey(const Key('qr-input')), texto);
    await tester.tap(find.byKey(const Key('generate-qr-button')));
    await tester.pumpAndSettle();

    final qr = find.byType(QrImageView);
    expect(qr, findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is SelectableText && widget.data == texto,
      ),
      findsOneWidget,
    );
  });

  testWidgets('recusa conteúdo com 201 caracteres', (tester) async {
    await tester.pumpWidget(const MeuApp());
    final texto = List.filled(201, 'a').join();

    await tester.enterText(find.byKey(const Key('qr-input')), texto);
    await tester.tap(find.byKey(const Key('generate-qr-button')));
    await tester.pump();

    expect(
      find.text('O conteúdo deve ter no máximo 200 caracteres.'),
      findsOneWidget,
    );
    expect(find.byType(QrImageView), findsNothing);
  });
}
