class FilmeItem {
  const FilmeItem({required this.titulo, required this.imageUrl});

  final String titulo;
  final String imageUrl;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FilmeItem &&
          other.titulo == titulo &&
          other.imageUrl == imageUrl;

  @override
  int get hashCode => Object.hash(titulo, imageUrl);

  factory FilmeItem.fromJson(Map<String, dynamic> json) {
    return FilmeItem(
      titulo: json['titulo'] as String,
      imageUrl: json['imageUrl'] as String,
    );
  }
}
