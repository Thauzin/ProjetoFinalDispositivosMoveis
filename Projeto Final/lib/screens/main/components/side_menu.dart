import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:admin/screens/dashboard/statics.dart';
import 'package:admin/screens/dashboard/dashboard_screen.dart';
import 'package:admin/screens/dashboard/collection.dart';
import 'package:admin/screens/dashboard/mylist.dart';
import 'package:admin/controllers/ThemeController.dart';
import 'package:provider/provider.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Image.asset("assets/images/logo2.png"),
          ),
          DrawerListTile(
            title: "Dashboard",
            svgSrc: "assets/icons/menu_dashboard.svg",
            press: () => context.go('/'),
          ),
          DrawerListTile(
            title: "Meus Jogos",
            svgSrc: "assets/icons/menu_like.svg",
            press: () => context.go('/mylist'),
          ),
          DrawerListTile(
            title: "Estatisticas",
            svgSrc: "assets/icons/menu_statics.svg",
            press: () => context.go('/statics'),
          ),
          DrawerListTile(
            title: "Jogos",
            svgSrc: "assets/icons/menu_games.svg",
            press: () => context.go('/collection'),
          ),
          DrawerListTile(
            title: "Perfil",
            svgSrc: "assets/icons/menu_profile.svg",
            press: () {},
          ),
          ListTile(
            leading: Icon(
              context.watch<ThemeController>().isDark
                  ? Icons.light_mode
                  : Icons.dark_mode,
              color: Colors.white54,
            ),
            title: Text("Tema", style: TextStyle(color: Colors.white54)),
            onTap: () => context.read<ThemeController>().alternarTema(),
          ),
        ],
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.press,
  }) : super(key: key);

  final String title, svgSrc;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      horizontalTitleGap: 0.0,
      leading: SvgPicture.asset(
        svgSrc,
        colorFilter: ColorFilter.mode(Colors.white54, BlendMode.srcIn),
        height: 16,
      ),
      title: Text(
        title,
        style: TextStyle(color: Colors.white54),
      ),
    );
  }
}
