import 'package:antinote_app/data/src/settings/registry.dart';
import 'package:antinote_app/ui/l10n/app_localizations.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatefulWidget {
  final SettingsRegistry registry;
  final Widget home;

  const App({super.key, required this.home, required this.registry});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void dispose() {
    widget.registry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.registry,

      builder: (context, child) {
        return SettingsScope(
          registry: widget.registry,

          child: DynamicColorBuilder(
            customBuilder: (schemes) {
              final dynamic = widget.registry.appearance.isDynamic;

              final ThemeData light;
              final ThemeData lightHighContrast;
              final ThemeData dark;
              final ThemeData darkHighContrast;

              if (dynamic) {
                light = widget.registry.appearance.create(
                  schemes?.light ?? widget.registry.appearance.light,
                );
                lightHighContrast = widget.registry.appearance.create(
                  schemes?.lightHighContrast ??
                      widget.registry.appearance.lightHighContrast,
                );
                dark = widget.registry.appearance.create(
                  schemes?.dark ?? widget.registry.appearance.dark,
                );
                darkHighContrast = widget.registry.appearance.create(
                  schemes?.darkHighContrast ??
                      widget.registry.appearance.darkHighContrast,
                );
              } else {
                light = widget.registry.appearance.create(
                  widget.registry.appearance.light,
                );
                lightHighContrast = widget.registry.appearance.create(
                  widget.registry.appearance.lightHighContrast,
                );
                dark = widget.registry.appearance.create(
                  widget.registry.appearance.dark,
                );
                darkHighContrast = widget.registry.appearance.create(
                  widget.registry.appearance.darkHighContrast,
                );
              }

              return MaterialApp(
                debugShowCheckedModeBanner: false,
                home: widget.home,
                title: 'ANTINOTE',

                theme: light,
                highContrastTheme: lightHighContrast,
                darkTheme: dark,
                highContrastDarkTheme: darkHighContrast,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  ...GlobalMaterialLocalizations.delegates,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
              );
            },
          ),
        );
      },
    );
  }
}
