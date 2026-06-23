import 'package:admin/responsive.dart';
import 'package:flutter/material.dart';
import 'package:admin/models/games_file.dart';
import '../../../constants.dart';
import 'file_info_games.dart';

class GamesWidget extends StatefulWidget {
  const GamesWidget({Key? key}) : super(key: key);

  @override
  State<GamesWidget> createState() => _GamesWidgetState();
}

class _GamesWidgetState extends State<GamesWidget> {
  List<GamesFile> jogos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final resultado = await buscarJogosBGG(""); 
    print("Jogos carregados: ${resultado.length}");
    setState(() {
      jogos = resultado;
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