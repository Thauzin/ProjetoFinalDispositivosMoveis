import 'package:admin/models/database_helper.dart';
import 'package:flutter/material.dart';
import '../../../constants.dart';
import 'chart.dart';
import 'storage_info_card.dart';

class StorageDetails extends StatefulWidget {
  const StorageDetails({Key? key}) : super(key: key);

  @override
  State<StorageDetails> createState() => _StorageDetailsState();
}

class _StorageDetailsState extends State<StorageDetails> {
  int totalJogos = 0;
  int totalBase = 0;
  int totalExpansao = 0;

  @override
  void initState() {
    super.initState();
    _carregarEstatisticas();
  }

  Future<void> _carregarEstatisticas() async {
    final total = await DatabaseHelper.totalJogos();
    final base = await DatabaseHelper.totalPorGenero('Jogo base');
    final expansao = await DatabaseHelper.totalPorGenero('Expansão');

    setState(() {
      totalJogos = total;
      totalBase = base;
      totalExpansao = expansao;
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
        children: [
          Text(
            "Estatisticas",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: defaultPadding),
          Chart(
            total: totalJogos,
            totalBase: totalBase,
            totalExpansao: totalExpansao,
          ),
          StorageInfoCard(
            svgSrc: "assets/icons/static_coop.svg",
            title: "Total na Coleção",
            color: const Color.fromARGB(255, 255, 38, 38),
            numOfFiles: totalJogos,
          ),
          StorageInfoCard(
            svgSrc: "assets/icons/static_competitive.svg",
            title: "Jogos Base",
            color: const Color.fromARGB(255, 38, 255, 255),
            numOfFiles: totalBase,
          ),
          StorageInfoCard(
            svgSrc: "assets/icons/static_blefe.svg",
            title: "Expansões",
            color: const Color.fromARGB(255, 38, 255, 85),
            numOfFiles: totalExpansao,
          ),
        ],
      ),
    );
  }
}
