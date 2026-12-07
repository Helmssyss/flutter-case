import 'package:flutter/material.dart';
import 'package:flutter_case/data/core/utils/page_router.dart';
import 'package:flutter_case/data/providers/favourite_provider.dart';
import 'package:flutter_case/hive_registrar.g.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();
  final FavouriteProvider favProvider = FavouriteProvider();
  await favProvider.cacheLoad();
  runApp(
    ChangeNotifierProvider<FavouriteProvider>.value(
      value: favProvider,
      child: const FlutterCaseApplication(),
    ),
  );
}

class FlutterCaseApplication extends StatefulWidget {
  const FlutterCaseApplication({super.key});

  @override
  State<FlutterCaseApplication> createState() => _FlutterCaseApplicationState();
}

class _FlutterCaseApplicationState extends State<FlutterCaseApplication> {
  late final PageRouter pageRouter;

  @override
  void initState() {
    pageRouter = PageRouter();
    pageRouter.makeRoute(initialLocation: "/splash");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: pageRouter.routerConfig);
  }
}
