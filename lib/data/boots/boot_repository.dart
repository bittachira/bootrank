import 'dart:convert';

import 'package:flutter/services.dart';

import '../../models/boot.dart';

class BootRepository {
  static Future<List<Boot>> loadBoots() async {
    final jsonString =
        await rootBundle.loadString('assets/data/boots.json');

    final List<dynamic> jsonData = jsonDecode(jsonString);

    return jsonData
        .map((boot) => Boot.fromJson(boot))
        .toList();
  }
}