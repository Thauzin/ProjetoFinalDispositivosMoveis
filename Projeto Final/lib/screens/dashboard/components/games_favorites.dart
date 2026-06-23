import 'package:admin/responsive.dart';
import 'package:flutter/material.dart';
import 'package:admin/models/games_file.dart';
import '../../../constants.dart';
import 'file_info_games.dart';
import 'package:admin/models/database_helper.dart';

class Games_Favorites extends StatefulWidget {
  const Games_Favorites({Key? key}) : super(key: key);

  @override
  State<Games_Favorites> createState() => _Games_FavoritesState();
}

class _Games_FavoritesState extends State<Games_Favorites> {
  List<GamesFile> jogos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final db = await DatabaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('colecao');

    setState(() {
      jogos = maps
          .map((item) => GamesFile(
                id: item['id_jogo'],
                title: item['nm_jogo'],
                icon: item['thumb'],
                genero: item['genero'],
                estacolecao: true,
              ))
          .toList();
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size _size = MediaQuery.of(context).size;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Minha Coleção",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        SizedBox(height: defaultPadding),
        isLoading
            ? Center(child: CircularProgressIndicator())
            : Responsive(
                mobile: FileInfoCardGridView(
                  jogos: jogos,
                  crossAxisCount: _size.width < 650 ? 2 : 4,
                  childAspectRatio: _size.width < 650 ? 0.8 : 1,
                ),
                tablet: FileInfoCardGridView(jogos: jogos),
                desktop: FileInfoCardGridView(
                  jogos: jogos,
                  childAspectRatio: _size.width < 1400 ? 1.1 : 1.4,
                ),
              ),
      ],
    );
  }
}

class FileInfoCardGridView extends StatelessWidget {
  const FileInfoCardGridView({
    Key? key,
    required this.jogos,
    this.crossAxisCount = 4,
    this.childAspectRatio = 1,
  }) : super(key: key);

  final List<GamesFile> jogos;
  final int crossAxisCount;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: jogos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: defaultPadding,
        mainAxisSpacing: defaultPadding,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) => FileInfoGame(info: jogos[index]),
    );
  }
}
