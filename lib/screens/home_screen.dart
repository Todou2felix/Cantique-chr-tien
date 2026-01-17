import 'package:flutter/material.dart';
import '../models/chant.dart';
import '../data/chant_repository.dart';
import '../services/favorites_service.dart';
import 'chant_detail_screen.dart';
import 'favorites_screen.dart';
import 'about_screen.dart';
import 'dart:ui';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ChantRepository _repository = ChantRepository();

  List<Chant> _allChants = [];
  Set<int> favoriteIds = {};
  String searchQuery = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initChants();
    _loadFavorites();
  }

  Future<void> _initChants() async {
    await _repository.initChants();
    final chants = await _repository.getAllChants();
    if (!mounted) return;
    setState(() {
      _allChants = chants;
      _loading = false;
    });
  }

  Future<void> _loadFavorites() async {
    final ids = await FavoritesService.getFavorites();
    if (!mounted) return;
    setState(() => favoriteIds = ids);
  }

  void _toggleFavorite(Chant chant) async {
    if (favoriteIds.contains(chant.numero)) {
      favoriteIds.remove(chant.numero);
    } else {
      favoriteIds.add(chant.numero);
    }
    setState(() {});
    await FavoritesService.toggleFavorite(chant.numero);
  }

  void _openChant(Chant chant) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ChantDetailScreen(chant: chant)),
    ).then((_) => _loadFavorites());
  }

  List<Chant> get filteredChants {
    if (searchQuery.isEmpty) return _allChants;

    final q = searchQuery.toLowerCase();
    return _allChants.where((chant) {
      return chant.titre.toLowerCase().contains(q) ||
          chant.numero.toString().contains(q) ||
          chant.langue.toLowerCase().contains(q);
    }).toList();
  }

  Widget _searchBar(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: TextField(
        onChanged: (value) => setState(() => searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Rechercher un chant...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: theme.cardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /// 🔹 ONGLET 1 : LISTE DES CHANTS
  Widget _chantsTab(ThemeData theme, List<Chant> list) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final chant = list[index];
          final isFav = favoriteIds.contains(chant.numero);

          return GestureDetector(
            onTap: () => _openChant(chant),
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      chant.numero.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      chant.titre,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isFav ? Icons.star : Icons.star_border,
                      color: isFav ? Colors.amber : Colors.grey,
                    ),
                    onPressed: () => _toggleFavorite(chant),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// 🔹 ONGLET 2 : NUMÉROS
  Widget _numbersTab(ThemeData theme, List<Chant> list) {
    final byNumero = {for (final c in list) c.numero: c};
    final numbers = byNumero.keys.toList()..sort();

    return Padding(
      padding: const EdgeInsets.all(12),
      child: GridView.builder(
        itemCount: numbers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.35,
        ),
        itemBuilder: (context, index) {
          final num = numbers[index];
          final chant = byNumero[num]!;
          final isFav = favoriteIds.contains(num);

          return InkWell(
            onTap: () => _openChant(chant),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      num.toString(),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    if (isFav) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.star, size: 18, color: Colors.amber),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,

        appBar: AppBar(
          title: const Text('LeSinaï'),
          centerTitle: true,
        ),

        //Drawer

        drawer: Drawer(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(26),
              bottomRight: Radius.circular(26),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18), // 🔥 flou plus fort
              child: Container(
                decoration: BoxDecoration(
                  // 🔥 transparence augmentée
                  color: Theme.of(context)
                      .scaffoldBackgroundColor
                      .withOpacity(0.55),
                ),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    // 🔷 HEADER EN VERRE
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 42, 16, 26),
                      decoration: BoxDecoration(
                        color: theme.scaffoldBackgroundColor,
                      ),
                      child: const Text(
                        'Recueil de chants',
                        style: TextStyle(
                          color: Color.fromARGB(255, 51, 40, 85),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // 🏠 ACCUEIL
                    ListTile(
                      leading: const Icon(Icons.home),
                      title: const Text('Accueil'),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),

                    // ⭐ FAVORIS
                    ListTile(
                      leading: const Icon(Icons.star),
                      title: const Text('Chants favoris'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FavoritesScreen(),
                          ),
                        ).then((_) => _loadFavorites());
                      },
                    ),

                    // ℹ️ À PROPOS
                    ListTile(
                      leading: const Icon(Icons.info_outline),
                      title: const Text('À propos'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AboutScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // Divider discret
                    Divider(
                      color: Colors.white.withOpacity(0.25),
                      indent: 16,
                      endIndent: 16,
                    ),

                    const SizedBox(height: 8),

                    // Footer optionnel
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'UEBC Mont-Sinaï de Dang',
                        style: TextStyle(
                          color: Color.fromARGB(255, 51, 40, 85),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ),


        //Fin Drawer


        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _searchBar(theme),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _chantsTab(theme, filteredChants),
                        _numbersTab(theme, filteredChants),
                      ],
                    ),
                  ),
                ],
              ),

        /// 🔻 TAB BAR EN BAS
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            border: Border(
              top: BorderSide(
                color: theme.dividerColor.withOpacity(0.4),
              ),
            ),
          ),
          child: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.library_music), text: 'Chants'),
              Tab(icon: Icon(Icons.format_list_numbered), text: 'Numéros'),
            ],
          ),
        ),
      ),
    );
  }
}
