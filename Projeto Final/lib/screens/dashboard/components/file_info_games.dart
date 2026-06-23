import 'package:admin/models/games_file.dart';
import 'package:flutter/material.dart';
import '../../../constants.dart';
import 'package:admin/models/database_helper.dart';

class FileInfoGame extends StatefulWidget {
  const FileInfoGame({
    Key? key,
    required this.info,
  }) : super(key: key);

  final GamesFile info;

  @override
  State<FileInfoGame> createState() => _FileInfoGameState();
}

class _FileInfoGameState extends State<FileInfoGame> {
  late bool estaColecao;

  @override
  void initState() {
    super.initState();
    _verificarColecao();
  }

  Future<void> _verificarColecao() async {
    final resultado = await DatabaseHelper.estaNaColecao(widget.info.id!);
    setState(() {
      estaColecao = resultado;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(defaultPadding * 0.75),
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
            ),
            child: Image.network(widget.info.icon!),
          ),
          Text(
            widget.info.title!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            widget.info.genero!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          GestureDetector(
            onTap: () async {
              if (estaColecao) {
                await DatabaseHelper.removerJogo(widget.info.id!);
              } else {
                await DatabaseHelper.adicionarJogo(
                  widget.info.id!,
                  widget.info.title!,
                  widget.info.icon!,
                  widget.info.genero!,
                );
              }
              setState(() {
                estaColecao = !estaColecao;
              });
            },
            child: Row(
              children: [
                Icon(
                  estaColecao ? Icons.check_circle : Icons.add_circle,
                  color: estaColecao ? Colors.green : Colors.grey,
                  size: 15,
                ),
                SizedBox(width: 4),
                Text(
                  estaColecao ? "Na coleção" : "Adicionar",
                  style: TextStyle(
                    color: estaColecao ? Colors.green : Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
