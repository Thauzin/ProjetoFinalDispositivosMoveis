import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:admin/controllers/menu_app_controller.dart';
import '../../constants.dart';
import 'components/header.dart';
import 'components/games_favorites.dart';
import '../main/components/side_menu.dart';

class MyList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: context.read<MenuAppController>().scaffoldKey,
      drawer: SideMenu(),
      body: SafeArea(
        child: SingleChildScrollView(
          primary: false,
          padding: EdgeInsets.all(defaultPadding),
          child: Column(
            children: [
              Header(),
              SizedBox(height: defaultPadding),
              Games_Favorites(),
            ],
          ),
        ),
      ),
    );
  }
}