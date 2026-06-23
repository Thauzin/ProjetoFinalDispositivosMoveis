import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final dio = Dio();

class GamesFile {
  final int? id;
  final String? icon, title, genero;
  final bool? estacolecao;

  GamesFile({this.id, this.icon, this.title, this.genero, this.estacolecao});
  
  factory GamesFile.fromJson(Map<String, dynamic> json) {
  return GamesFile(
    id: json['id_jogo'],
    icon: json['thumb'] ?? "assets/icons/xd_file.svg",
    title: json['nm_jogo'],
    genero: json['tp_jogo'] == 'b' ? "Jogo base" : "Expansão",
    estacolecao: false,
  );
}
}

Future<String> buscarTpJogo(int id) async {
  final token = dotenv.env['ACESS_TOKEN'];
  try {
    final response = await dio.get(
      'https://ludopedia.com.br/api/v1/jogos/$id',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    final tp = response.data['tp_jogo'];
    return tp == 'b' ? 'Jogo base' : tp == 'e' ? 'Expansão' : 'Desconhecido';
  } catch (e) {
    return 'Desconhecido';
  }
}

Future<List<GamesFile>> buscarJogosBGG(String query) async {
  print("Buscando jogos: $query");
  final token = dotenv.env['ACESS_TOKEN'];

  try {
    final response = await dio.get(
      'https://ludopedia.com.br/api/v1/jogos',
      queryParameters: {'nm_jogo': query},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    print("Status code: ${response.statusCode}");

    final List items = response.data['jogos'] ?? [];
    List<GamesFile> jogos = [];

    for (var item in items) {
      final id = item['id_jogo'] as int;
      final genero = await buscarTpJogo(id);
      print("Jogo: ${item['nm_jogo']} - $genero");

      jogos.add(GamesFile(
        id: id,
        icon: item['thumb'] ?? "assets/icons/xd_file.svg",
        title: item['nm_jogo'],
        genero: genero,
        estacolecao: false,
      ));
    }

    return jogos;
  } catch (e) {
    print("Erro: $e");
    return [];
  }
}

List<GamesFile> demoGamesFiles = [];