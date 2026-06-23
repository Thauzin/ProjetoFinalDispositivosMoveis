import 'package:flutter/material.dart';

class CloudStorageInfo {
  final String? svgSrc, title;
  final int? numjogos;
  final Color? color;

  CloudStorageInfo({
    this.svgSrc,
    this.title,
    this.numjogos,
    this.color,
  });
}

List demoMyFiles = [
  CloudStorageInfo(
    title: "Desejados",
    numjogos: 1328,
    svgSrc: "assets/icons/menu_like.svg",
    color: const Color.fromARGB(255, 255, 241, 38),
  ),
  CloudStorageInfo(
    title: "Coleção",
    numjogos: 1328,
    svgSrc: "assets/icons/menu_games.svg",
    color: const Color.fromARGB(255, 255, 241, 38),
  ),
];
