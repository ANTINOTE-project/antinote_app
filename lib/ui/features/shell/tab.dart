import 'dart:async';
import 'dart:io';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/src/accounts/registry.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/button.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:antinote_app/ui/widgets/loading_custom_scroll_view.dart';
import 'package:flutter/foundation.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

typedef LoadingIndicatorBuilder = Widget Function({
  required List<Widget> slivers,
});

mixin PageMixin<T extends StatefulWidget> on State<T> {
  Future<void> loadPage();

  bool loaded = false;

  // TODO: Bring back stream loader when we figure out how to pass exceptions.
  Future<void>? _loader;
  Object? _error;
  StackTrace? _errorStackTrace;

  @override
  Future<void> didChangeDependencies() async {
    super.didChangeDependencies();

    if (!loaded && _loader == null) {
      await reload();
    }
  }

  // We put two distinct refresh indicators because both can be visible at the
  // same time while we animate a transition between both states.
  final GlobalKey<LoadingCustomScrollViewState> unloadedLoadingIndicator =
      GlobalKey();
  final GlobalKey<LoadingCustomScrollViewState> erroredLoadingIndicator =
      GlobalKey();
  final GlobalKey<LoadingCustomScrollViewState> loadedLoadingIndicator =
      GlobalKey();

  GlobalKey<LoadingCustomScrollViewState>? get curLoadingIndicator =>
      switch (true) {
        _ when loadedLoadingIndicator.currentState != null =>
          loadedLoadingIndicator,
        _ when erroredLoadingIndicator.currentState != null =>
          erroredLoadingIndicator,
        _ when unloadedLoadingIndicator.currentState != null =>
          unloadedLoadingIndicator,

        _ => null,
      };

  ScrollNotificationPredicate get appBarNotificationPredicate =>
      (notification) =>
          !(curLoadingIndicator?.currentState?.isSpringingBack ?? false) &&
          defaultScrollNotificationPredicate(notification);

  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  );

  Widget buildLoading(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    double? progress,
  ) {
    return buildLoadingIndicator(
      slivers: [
        SliverFillRemaining(
          child: Column(
            mainAxisAlignment: .center,
            children: [LoadingWidget(progress: progress)],
          ),
        ),
      ],
    );
  }

  Widget buildErrored(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    Object? error,
    StackTrace? stackTrace,
  ) {
    final (IconData icon, String title, String? subtitle) = switch (error) {
      AuthException() || UnexpectedCASRedirect() => (
        HugeIconsSolid.userBlock01,
        context.l10n.errorCredentials,
        context.l10n.errorCredentialsSubtitle,
      ),
      IOException() || TimeoutException() => (
        HugeIconsSolid.wifiOff01,
        context.l10n.errorNoConnection,
        context.l10n.errorNoConnectionSubtitle,
      ),
      SessionException e => (
        HugeIconsSolid.alertCircle,
        context.l10n.errorPronote,
        e.title,
      ),
      _ => (HugeIconsSolid.bug02, context.l10n.anErrorOccurred, null),
    };

    return buildLoadingIndicator(
      slivers: [
        SliverFillRemaining(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Icon(icon, size: 48, color: context.c.error),

              Padding(
                padding: const .symmetric(vertical: 4),
                child: Text(
                  title,
                  style: context.tt.titleMedium?.copyWith(
                    color: context.c.error,
                    fontWeight: .bold,
                  ),
                  textAlign: .center,
                ),
              ),

              if (subtitle != null)
                Padding(
                  padding: const .symmetric(horizontal: 24),
                  child: Text(
                    subtitle,
                    style: context.tt.bodyMedium?.copyWith(
                      color: context.c.onSurfaceVariant,
                    ),
                    textAlign: .center,
                  ),
                ),

              Padding(
                padding: const .only(left: 12, right: 12, top: 16),
                child: ButtonWidget(
                  onPressed: reload,
                  label: context.l10n.retry,
                  icon: HugeIconsSolid.reload,
                ),
              ),

              if (kDebugMode)
                Padding(
                  padding: const .only(left: 12, right: 12, top: 8),
                  child: ButtonWidget(
                    onPressed: () {
                      logger.fine(
                        '[${error.runtimeType}] $error',
                        error,
                        stackTrace,
                      );
                    },
                    label: 'Show error in console',
                    variant: .secondary,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  void _updateCallback() {
    logger.info('Loading page $runtimeType...');

    _loader = loadPage();
    _loader!.then(
      (_) => _onLoaded(null, null),
      onError: (Object error, StackTrace stackTrace) =>
          _onLoaded(error, stackTrace),
    );
  }

  void _onLoaded(Object? error, StackTrace? stackTrace) {
    if (!mounted) return;

    setState(() {
      loaded = true;
      _loader = null;
      _error = error;
      _errorStackTrace = stackTrace;
    });
  }

  Future<void> reload({bool fromLoadingIndicator = false}) async {
    if (_loader != null) {
      try {
        await _loader!;
      } catch (_) {
        /* We log errors in the builder directly. */
      }
      return;
    }

    if (!fromLoadingIndicator) {
      curLoadingIndicator?.currentState?.show();
    }

    _updateCallback();

    try {
      await _loader;
    } catch (_) {
      /* We log errors in the builder directly. */
    }
  }

  /// This should be used as a parameter for refresh indicators.
  Future<void> plainRefresh() async => await reload(fromLoadingIndicator: true);

  @override
  @mustCallSuper
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _loader,
      builder: (context, snapshot) {
        late Widget child;

        final (error, stackTrace) = _loader == null
            ? (_error, _errorStackTrace)
            : (snapshot.error, snapshot.stackTrace);

        if (error != null) {
          child = buildErrored(
            context,
            ({required slivers}) => LoadingCustomScrollView(
              key: erroredLoadingIndicator,
              onRefresh: plainRefresh,
              slivers: slivers,
            ),
            error,
            stackTrace,
          );
        } else if (snapshot.connectionState == .done ||
            loaded ||
            (snapshot.connectionState == .active && snapshot.hasData)) {
          child = buildLoaded(
            context,
            ({required slivers}) => LoadingCustomScrollView(
              key: loadedLoadingIndicator,
              onRefresh: plainRefresh,
              slivers: slivers,
            ),
            snapshot.connectionState == .active,
          );
        } else {
          child = buildLoading(
            context,
            ({required slivers}) => LoadingCustomScrollView(
              key: unloadedLoadingIndicator,
              onRefresh: plainRefresh,
              slivers: slivers,
            ),
            null,
          );
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.fastOutSlowIn,
          child: child,
        );
      },
    );
  }
}

mixin TabMixin<T extends StatefulWidget> on PageMixin<T> {
  Set<String> get loadChannels => {'communication'};

  bool get registerHook => true;

  Future<void> loadWithSession(RemoteSession session) {
    if (!mounted) return Future.value();

    return load(session);
  }

  Future<void> load(RemoteSession session);

  AccountRegistry? _curRegistry;

  @override
  Future<void> loadPage() async {
    if (!mounted) return;

    _curRegistry = context.ar;
    await _curRegistry!.runTask(
      context: context,
      channels: loadChannels,
      callback: loadWithSession,
      debugLabel: 'Reload page $runtimeType',
      retry: true,
      registerHook: registerHook,
    );
  }

  @override
  void dispose() {
    _curRegistry?.unregisterHook(loadWithSession);

    super.dispose();
  }
}
