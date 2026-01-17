class Chant {
  final int numero;
  final String titre;
  final String langue;
  final int pageStart;
  final int pageEnd;
  final String columnStart;

  // 🔥 texte officiel à afficher
  final String parolesRaw;

  Chant({
    required this.numero,
    required this.titre,
    required this.parolesRaw,
    required this.langue,
    required this.pageStart,
    required this.pageEnd,
    required this.columnStart,
  });

  Map<String, dynamic> toMap() {
    return {
      'numero': numero,
      'titre': titre,
      'paroles_raw': parolesRaw,
      'langue': langue,
      'page_start': pageStart,
      'page_end': pageEnd,
      'column_start': columnStart,
    };
  }

  factory Chant.fromMap(Map<String, dynamic> map) {
    return Chant(
      numero: map['numero'] ?? 0,
      titre: (map['titre'] ?? '').toString(),
      parolesRaw: (map['paroles_raw'] ?? '').toString(),
      langue: (map['langue'] ?? 'unknown').toString(),
      pageStart: map['page_start'] ?? 0,
      pageEnd: map['page_end'] ?? 0,
      columnStart: (map['column_start'] ?? '').toString(),
    );
  }
}
