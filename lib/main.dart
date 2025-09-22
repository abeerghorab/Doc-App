/*import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/core/router/app_route.dart';
import 'package:docapp/core/router/routes.dart';
import 'package:docapp/core/style/app_themes.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioFactory.init();
  await SharedPreferenecesHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppThemes.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoute().onGenerateRoute,
      initialRoute: Routes.splash,
    );
  }
}*/
/*import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/core/router/app_route.dart';
import 'package:docapp/core/router/routes.dart';
import 'package:docapp/core/style/app_themes.dart';
import 'package:docapp/features/home/logic/home_provider.dart'; // ✅ ضيف الاستيراد
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // ✅ ضروري

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioFactory.init();
  await SharedPreferenecesHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()), // ✅ هنا
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: AppThemes.lightTheme,
        debugShowCheckedModeBanner: false,
        onGenerateRoute: AppRoute().onGenerateRoute,
        initialRoute: Routes.splash,
      ),
    );
  }
}*/
import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/core/router/app_route.dart';
import 'package:docapp/core/router/routes.dart';
import 'package:docapp/core/style/app_themes.dart';
import 'package:docapp/features/home/logic/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioFactory.init();
  await SharedPreferenecesHelper.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => HomeProvider()..getAllSpecializations(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppThemes.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoute().onGenerateRoute,
      initialRoute: Routes.splash,
    );
  }
}
