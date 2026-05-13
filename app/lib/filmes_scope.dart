import 'package:flutter/material.dart';

import 'models/filme_item.dart';

/// Disponibiliza a lista de filmes carregada na inicialização para as rotas.
class FilmesScope extends InheritedWidget {
  const FilmesScope({super.key, required this.filmes, required super.child});

  final List<FilmeItem> filmes;

  static List<FilmeItem> of(BuildContext context) {
    final FilmesScope? scope = context
        .dependOnInheritedWidgetOfExactType<FilmesScope>();
    assert(scope != null, 'FilmesScope não encontrado na árvore de widgets.');
    return scope!.filmes;
  }

  @override
  bool updateShouldNotify(FilmesScope oldWidget) =>
      !identical(filmes, oldWidget.filmes);
}
