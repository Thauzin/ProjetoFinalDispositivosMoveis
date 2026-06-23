import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:admin/controllers/menu_app_controller.dart';
import 'package:admin/controllers/ThemeController.dart';
import 'package:admin/screens/dashboard/components/storage_info_card.dart';

void main() {
  group('Testes de Widget', () {
    testWidgets('1 - StorageInfoCard deve exibir título', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StorageInfoCard(
              title: 'Jogos Base',
              svgSrc: 'assets/icons/static_coop.svg',
              numOfFiles: 10,
              color: Colors.blue,
            ),
          ),
        ),
      );

      expect(find.text('Jogos Base'), findsOneWidget);
    });

    testWidgets('2 - StorageInfoCard deve exibir quantidade', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StorageInfoCard(
              title: 'Expansões',
              svgSrc: 'assets/icons/static_coop.svg',
              numOfFiles: 5,
              color: Colors.red,
            ),
          ),
        ),
      );

      expect(find.text('5 jogos'), findsOneWidget);
    });

    testWidgets('3 - ThemeController deve alternar tema', (tester) async {
      final themeController = ThemeController();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: themeController,
          child: Consumer<ThemeController>(
            builder: (context, controller, _) => MaterialApp(
              home: Scaffold(
                body: Text(controller.isDark ? 'Escuro' : 'Claro'),
              ),
            ),
          ),
        ),
      );

      expect(find.text('Escuro'), findsOneWidget);
      await themeController.alternarTema();
      await tester.pump();
      expect(find.text('Claro'), findsOneWidget);
    });
  });
}