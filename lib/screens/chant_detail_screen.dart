import 'package:flutter/material.dart';
import '../models/chant.dart';
import '../services/favorites_service.dart';
import 'package:share_plus/share_plus.dart';


class ChantDetailScreen extends StatefulWidget {
  final Chant chant;

  const ChantDetailScreen({super.key, required this.chant});

  @override
  State<ChantDetailScreen> createState() => _ChantDetailScreenState();
}

class _ChantDetailScreenState extends State<ChantDetailScreen> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final value = await FavoritesService.isFavorite(widget.chant.numero);
    if (!mounted) return;
    setState(() => isFavorite = value);
  }

  Future<void> _toggleFavorite() async {
    await FavoritesService.toggleFavorite(widget.chant.numero);
    await _loadFavorite();
  }

  bool _isRefrainLine(String line) {
    final s = line.trim().toLowerCase();
    return s.startsWith('refrain') || s.startsWith('r:') || s.startsWith('r -');
  }

  bool _isAuthorLine(String line) {
    final s = line.trim().toLowerCase();
    return s.startsWith('auteur') ||
        s.startsWith('author') ||
        s.startsWith('paroles') ||
        s.startsWith('texte') ||
        s.startsWith('words') ||
        s.startsWith('musique') ||
        s.startsWith('music') ||
        s.startsWith('compositeur') ||
        s.startsWith('composer') ||
        s.startsWith('traduction') ||
        s.startsWith('trad.');
  }

  List<InlineSpan> _buildStyledSpans(ThemeData theme) {
    final lines = widget.chant.parolesRaw.split('\n');

    // détecter “auteur” dans les 1..3 dernières lignes non vides
    final nonEmpty = <int>[];
    for (int i = 0; i < lines.length; i++) {
      if (lines[i].trim().isNotEmpty) nonEmpty.add(i);
    }

    final authorIndexes = <int>{};
    for (int k = 1; k <= 3 && k <= nonEmpty.length; k++) {
      final idx = nonEmpty[nonEmpty.length - k];
      if (_isAuthorLine(lines[idx])) authorIndexes.add(idx);
    }

    final baseStyle = theme.textTheme.bodyLarge?.copyWith(
          fontSize: 18,
          height: 1.75,
        ) ??
        const TextStyle(fontSize: 18, height: 1.75);

    final refrainStyle = baseStyle.copyWith(
      fontStyle: FontStyle.italic,
      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.95),
    );

    final authorStyle = baseStyle.copyWith(
      fontStyle: FontStyle.italic,
      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.75),
    );

    final spans = <InlineSpan>[];

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i]; // ⚠️ on ne trim pas pour respecter exactement

      TextStyle style = baseStyle;
      if (_isRefrainLine(line)) style = refrainStyle;
      if (authorIndexes.contains(i)) style = authorStyle;

      spans.add(TextSpan(text: line, style: style));

      // conserver les sauts de ligne tels quels
      if (i != lines.length - 1) spans.add(const TextSpan(text: '\n'));
    }

    return spans;
  }

  // Logique de partage de chants
      void _shareChant() {
      final chant = widget.chant;

      final textToShare = '''
    ${chant.titre}
    Chant n° ${chant.numero}

    ${chant.parolesRaw}

    — Partagé depuis l’application LeSinaï
    ''';

      Share.share(
        textToShare,
        subject: '${chant.titre} (Chant ${chant.numero})',
      );
    }
  //fin de logique...

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      // ✅ AppBar = titre du chant
      appBar: AppBar(
        title: Text(
          widget.chant.titre,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: isFavorite ? Colors.amber : null,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 18), // ✅ plus large
          children: [
            // ✅ Header plus compact
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Badge numéro
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'N° ${widget.chant.numero}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  
                ],
              ),
            ),

            const SizedBox(height: 0),

            // ✅ Paroles: padding réduit + largeur max
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 12, // ✅ plus large
                vertical: 16,
              ),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: SelectableText.rich(
                TextSpan(children: _buildStyledSpans(theme)),
                textAlign: TextAlign.center, // ✅ centrage
              ),
            ),

            const SizedBox(height: 14),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _shareChant,
                    icon: const Icon(Icons.share_outlined),
                    label: const Text('Partager'),
                  ),

                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _toggleFavorite,
                    icon: Icon(isFavorite ? Icons.star : Icons.star_border),
                    label: Text(isFavorite ? 'Favori' : 'Ajouter'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
