import 'dart:convert';
import 'package:flutter/services.dart';
import 'local_database.dart';
import '../models/chant.dart';

class ChantRepository {
  final LocalDatabase _db = LocalDatabase();

  Future<void> initChants() async {
    final existing = await _db.getChants();
    if (existing.isNotEmpty) return; // déjà initialisé

    final data = await rootBundle.loadString('assets/data/chants.json');
    final List<dynamic> jsonResult = json.decode(data);

    final List<Chant> chantsList =
        jsonResult.map((item) => Chant.fromMap(item)).toList();

    await _db.insertChantsBatch(chantsList);
  }

  Future<List<Chant>> getAllChants() async {
    return await _db.getChants();
  }
}
