import 'package:flutter_test/flutter_test.dart';
import 'package:admin/models/database_helper.dart';

void main() {
  group('Teste de Integração - Banco de Dados', () {
    test('1 - deve adicionar e verificar jogo na coleção', () async {
      await DatabaseHelper.adicionarJogo(
        999,
        'Jogo Teste',
        'https://example.com/thumb.jpg',
        'Jogo base',
      );

      final estaNaColecao = await DatabaseHelper.estaNaColecao(999);
      expect(estaNaColecao, true);

      // limpa após o teste
      await DatabaseHelper.removerJogo(999);
      final removido = await DatabaseHelper.estaNaColecao(999);
      expect(removido, false);
    });
  });
}