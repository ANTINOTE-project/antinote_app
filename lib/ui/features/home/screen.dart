import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/protos/account.pb.dart';
import 'package:antinote_app/data/src/home_page/manager.dart';
import 'package:antinote_app/ui/features/home/chips.dart';
import 'package:antinote_app/ui/features/settings/screen.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class HomePageScope extends InheritedWidget {
  final HomePageManager manager;

  const HomePageScope({super.key, required this.manager, required super.child});

  @override
  bool updateShouldNotify(HomePageScope old) {
    return old.manager != manager;
  }

  static HomePageScope of(BuildContext context) {
    final HomePageScope? result = context
        .dependOnInheritedWidgetOfExactType<HomePageScope>();
    assert(result != null, 'No HomePageScope found in context');
    return result!;
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with PageMixin<HomeScreen>, TabMixin<HomeScreen> {
  HomePageManager homePageManager = HomePageManager();
  AntinoteAccount? account;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: HomePageChips(
          account: account,
          manager: homePageManager,
          reloadPage: () async {
            if (!mounted) return;

            await reload();
          },
        ),
        notificationPredicate: (notification) {
          return !(curLoadingIndicator?.currentState?.isSpringingBack ??
                  false) &&
              defaultScrollNotificationPredicate(notification);
        },
        actions: [
          IconButton(
            icon: const Icon(HugeIconsSolid.settings02),
            tooltip: context.l10n.goToAppSettings,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const SettingsScreen();
                  },
                ),
              );
            },
          ),
        ],
      ),

      body: super.build(context),
    );
  }

  @override
  Widget buildErrored(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    Object? error,
    StackTrace? stackTrace,
  ) {
    return Center(
      child: super.buildErrored(
        context,
        buildLoadingIndicator,
        error,
        stackTrace,
      ),
    );
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    assert(!partial, 'This loaded page does not support partial loading yet.');

    return HomePageScope(
      manager: homePageManager,

      child: buildLoadingIndicator(
        slivers: [
          SliverPadding(
            padding: const .symmetric(horizontal: 12),
            sliver: SliverMainAxisGroup(
              slivers: [
                for (final widget in homePageManager.loadedWidgets)
                  SliverSafeArea(
                    top: false,
                    bottom: false,
                    minimum: const .symmetric(vertical: 12),
                    sliver: ValueListenableBuilder(
                      valueListenable: widget,
                      builder: (context, value, child) {
                        return widget.descriptor.buildSliver(
                          context,
                          widget,
                          value,
                        );
                      },
                    ),
                  ),

                const SliverSafeArea(
                  sliver: SliverPadding(padding: .only(top: 32)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Future<void> load(RemoteSession session) async {
    homePageManager = HomePageManager();
    await homePageManager.initialize(context, session);

    if (!mounted) return;

    final storedAccount = await context.ar.storage.getAccount(
      context.ar.curAccountUid!,
    );
    setState(() => account = storedAccount);

    logger.info(
      'Loaded home page with ${homePageManager.loadedWidgets.length} widget(s) using ${homePageManager.initialized}',
    );
  }
}
