import 'package:flutter/material.dart';
import 'package:flutter_case/data/core/utils/page_router.dart';
import 'package:flutter_case/data/providers/settings_provider.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(
    ChangeNotifierProvider<SettingsProvider>(
      create: (context) => SettingsProvider(),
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
    return Selector<SettingsProvider, ThemeMode>(
      selector: (p0, p1) => p1.themeMode,
      builder: (context, themeMode, child) => MaterialApp.router(
        themeMode: themeMode,
        routerConfig: pageRouter.routerConfig,
      ),
    );
  }
}
