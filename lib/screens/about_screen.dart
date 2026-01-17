import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String aboutText = '';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadAbout();
  }

  Future<void> _loadAbout() async {
    // about_pages.json = ["page1", "page2", "page3", "page4"]
    final raw = await rootBundle.loadString('assets/data/about_pages.json');
    final List<dynamic> decoded = jsonDecode(raw);
    final pages = decoded.map((e) => e.toString()).toList();

    setState(() {
      // ✅ juste le texte : on concatène avec deux lignes entre pages
      aboutText = pages.join('\n');
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('À propos'),
        centerTitle: true,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
              children: [
                // ✅ Logo + titre (simple)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(18),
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
                      // Logo (remplace le path si besoin)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/images/logo.png',
                          height: 96,
                          width: 96,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) {
                            // Si logo pas encore ajouté, placeholder propre
                            return Container(
                              height: 96,
                              width: 96,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                Icons.church,
                                size: 42,
                                color: theme.colorScheme.primary,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'À propos du recueil',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                     /* const SizedBox(height: 6),
                      Text(
                        'Texte officiel (pages 1 à 4)',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                        ),
                      ),
                      */
                    ],
                  ),
                ),


                // ✅ Texte uniquement, bien présenté
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: SelectableText(
                    aboutText,
                   textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.75,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
