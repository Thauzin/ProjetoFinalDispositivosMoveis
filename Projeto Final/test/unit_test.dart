import 'package:flutter_test/flutter_test.dart';
import 'package:admin/models/games_file.dart';
import 'package:admin/controllers/ThemeController.dart';
import 'package:admin/controllers/menu_app_controller.dart';

void main() {
  // Testes do ThemeController
  group('ThemeController', () {
    test('1 - tema inicial deve ser escuro', () {
      final controller = ThemeController();
      expect(controller.isDark, true);
    });

    test('2 - alternarTema deve mudar isDark', () async {
      final controller = ThemeController();
      expect(controller.isDark, true);
      await controller.alternarTema();
      expect(controller.isDark, false);
    });
  });

  // Testes do GamesFile
  group('GamesFile', () {
    test('3 - fromJson deve criar GamesFile corretamente', () {
      final json = {
        'id_jogo': 123,
        'nm_jogo': 'Catan',
        'thumb': 'https://example.com/catan.jpg',
        'tp_jogo': 'b',
      };

      final jogo = GamesFile.fromJson(json);

      expect(jogo.id, 123);
      expect(jogo.title, 'Catan');
      expect(jogo.genero, 'Jogo base');
      expect(jogo.estacolecao, false);
    });

    test('4 - fromJson com tp_jogo e deve retornar Expansão', () {
      final json = {
        'id_jogo': 456,
        'nm_jogo': 'Catan Expansão',
        'thumb': 'https://example.com/catan_exp.jpg',
        'tp_jogo': 'e',
      };

      final jogo = GamesFile.fromJson(json);
      expect(jogo.genero, 'Expansão');
    });

    test('5 - GamesFile deve armazenar estacolecao corretamente', () {
      final jogo = GamesFile(
        id: 1,
        title: 'Teste',
        icon: 'assets/icons/xd_file.svg',
        genero: 'Jogo base',
        estacolecao: true,
      );

      expect(jogo.estacolecao, true);
    });
  });
}