import 'package:admin/constants.dart';
import 'package:admin/controllers/menu_app_controller.dart';
import 'package:admin/controllers/ThemeController.dart';
import 'package:admin/screens/main/main_screen.dart';
import 'package:admin/screens/dashboard/statics.dart';
import 'package:admin/screens/dashboard/collection.dart';
import 'package:admin/screens/dashboard/mylist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

// providers globais acessíveis fora do contexto do GoRouter
final _menuController = MenuAppController();
final _themeController = ThemeController();

GoRouter _buildRouter() {
  return GoRouter(
    routes: [
GoRoute(
  path: '/',
  builder: (context, state) => MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: _menuController),
      ChangeNotifierProvider.value(value: _themeController),
    ],
    child: MainScreen(),
  ),
),
      GoRoute(
        path: '/statics',
        builder: (context, state) => ChangeNotifierProvider.value(
          value: _menuController,
          child: Statics(),
        ),
      ),
      GoRoute(
        path: '/collection',
        builder: (context, state) => ChangeNotifierProvider.value(
          value: _menuController,
          child: Collection(),
        ),
      ),
      GoRoute(
        path: '/mylist',
        builder: (context, state) => ChangeNotifierProvider.value(
          value: _menuController,
          child: MyList(),
        ),
      ),
    ],
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(
    ChangeNotifierProvider.value(
      value: _themeController,
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  final _router = _buildRouter();

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();

    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
      title: 'Board Games Control',
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        canvasColor: Colors.grey[200],
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bgColor,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
            .apply(bodyColor: Colors.white),
        canvasColor: secondaryColor,
      ),
      themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
    );
  }
}