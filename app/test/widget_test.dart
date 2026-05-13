import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:example_application/main.dart';
import 'package:example_application/models/filme_item.dart';
import 'package:example_application/router/app_router.dart';

void main() {
  testWidgets('Renderiza tela inicial de filmes', (WidgetTester tester) async {
    await tester.pumpWidget(
      MainApp(
        filmes: const <FilmeItem>[
          FilmeItem(
            titulo: 'A Origem',
            imageUrl: 'https://example.com/poster.jpg',
          ),
        ],
        appRouter: AppRouter(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Movie App - Lista de Filmes'), findsOneWidget);
    expect(find.text('A Origem'), findsOneWidget);
  });

  testWidgets(
    'AutoRoute: catálogo abre detalhes e voltar retorna ao catálogo',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MainApp(
          filmes: const <FilmeItem>[
            FilmeItem(
              titulo: 'A Origem',
              imageUrl: 'https://example.com/poster.jpg',
            ),
          ],
          appRouter: AppRouter(),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Detalhes do Filme'), findsNothing);

      await tester.ensureVisible(find.text('A Origem'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('A Origem'));
      await tester.pumpAndSettle();

      expect(find.text('Detalhes do Filme'), findsOneWidget);
      expect(find.text('A Origem'), findsWidgets);

      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      expect(find.text('Detalhes do Filme'), findsNothing);
      expect(find.text('Movie App - Lista de Filmes'), findsOneWidget);
    },
  );
}
