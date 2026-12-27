import 'dart:async';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/features/communication/models.dart';
import 'package:antinote_app/ui/features/communication/news.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

import 'discussion.dart';

class CommunicationScreen extends StatefulWidget {
  const CommunicationScreen({super.key});

  @override
  State<CommunicationScreen> createState() => _CommunicationScreenState();
}

class _CommunicationScreenState extends State<CommunicationScreen>
    with PageMixin<CommunicationScreen>, TabMixin<CommunicationScreen> {
  CommunicationFilter filter = CommunicationFilter.defaultFilter;
  List<CommunicationThreadPreview> threads = [];

  final _searchController = TextEditingController();
  final _types = <CommunicationType>{};
  bool _unreadOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _showFilters() {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.c.surfaceContainerLowest,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) {
          void update(VoidCallback change) {
            setState(change);
            setSheetState(() {});
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const .fromLTRB(12, 0, 12, 16),
              child: Column(
                mainAxisSize: .min,
                spacing: 16,

                children: [
                  ListWidget.list(
                    isSliver: false,
                    isColumn: true,
                    shrinkWrap: true,
                    items: [
                      for (final type in CommunicationType.values)
                        TileWidgetData(
                          leading: Icon(switch (type) {
                            .discussion => HugeIconsSolid.conversation,
                            .news => HugeIconsSolid.news01,
                            .poll => HugeIconsSolid.pieChart,
                          }),
                          title: Text(switch (type) {
                            .discussion =>
                              context.l10n.communicationDiscussions,
                            .news => context.l10n.communicationNews,
                            .poll => context.l10n.communicationPolls,
                          }),
                          switchValue: _types.contains(type),
                          onSwitchChanged: (value) => update(
                            () =>
                                value ? _types.add(type) : _types.remove(type),
                          ),
                        ),
                    ],
                  ),

                  ListWidget.list(
                    isSliver: false,
                    isColumn: true,
                    shrinkWrap: true,
                    items: [
                      TileWidgetData(
                        leading: const Icon(HugeIconsSolid.mail01),
                        title: Text(context.l10n.communicationUnreadOnly),
                        switchValue: _unreadOnly,
                        onSwitchChanged: (value) =>
                            update(() => _unreadOnly = value),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    final visible = threads.search(
      query: _searchController.text,
      types: _types,
      unreadOnly: _unreadOnly,
    );

    return Scaffold(
      appBar: AppBar(
        notificationPredicate: appBarNotificationPredicate,
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: TextField(
            controller: _searchController,
            keyboardType: .webSearch,
            style: context.tt.bodyLarge,
            onChanged: (_) => setState(() {}),
            decoration: .new(
              constraints: const .new(minHeight: 56, maxHeight: 56),
              filled: true,
              fillColor: context.c.surfaceContainer,
              border: const ShapedInputBorder(
                shape: RoundedRectangleBorder(
                  borderRadius: .all(.circular(28)),
                ),
                borderSide: .none,
              ),
              hintText: context.l10n.communicationSearchHint,
              hintStyle: context.tt.bodyLarge?.copyWith(
                color: context.c.onSurfaceVariant,
                fontVariations: [const .new('ROND', 100)],
              ),
              contentPadding: const .fromLTRB(24, 8, 4, 8),
              suffixIcon: Padding(
                padding: const .only(right: 4),
                child: IconButton(
                  onPressed: _showFilters,
                  icon: Badge(
                    isLabelVisible: _types.isNotEmpty || _unreadOnly,
                    child: const Icon(
                      HugeIconsSolid.filter,
                      size: 24,
                      opticalSize: 48,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        titleSpacing: 16,
      ),

      body: buildLoadingIndicator(
        slivers: [
          if (visible.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: .center,
                spacing: 6,
                children: [
                  Icon(
                    HugeIconsSolid.searchList01,
                    color: context.c.outline,
                    size: 44,
                  ),
                  Text(
                    context.l10n.communicationNoResults,
                    style: TextStyle(
                      color: context.c.outline,
                      fontWeight: .bold,
                    ),
                  ),
                ],
              ),
            )
          else
            SliverSafeArea(
              top: false,
              sliver: SliverPadding(
                padding: const .symmetric(horizontal: 12, vertical: 8),

                sliver: ListWidget(
                  items: visible,

                  itemBuilder: (context, thread, borderRadius) {
                    final subtitle = thread.category != null
                        ? '${thread.category} - ${thread.authorName}'
                        : thread.authorName;

                    return TileWidget(
                      borderRadius: borderRadius,

                      title: Text(
                        thread.title == null ? subtitle : thread.title!,
                      ),
                      subtitle: thread.title == null ? null : Text(subtitle),

                      leading: Badge(
                        isLabelVisible: !thread.read,
                        smallSize: 7,

                        child: Icon(switch (thread.commType) {
                          .discussion => HugeIconsSolid.conversation,
                          .news => HugeIconsSolid.news01,
                          .poll => HugeIconsSolid.pieChart,
                        }, size: 24),
                      ),

                      trailing: Text(
                        context.l10n.monthDay(thread.publishDate),

                        style: context.tt.bodySmall?.copyWith(
                          fontWeight: .w800,
                          color: context.c.outline,
                        ),
                      ),

                      onLongPress: () async {
                        await context.ar.runTask(
                          context: context,
                          channels: const {},
                          callback: (session) async {
                            switch (thread.commType) {
                              case .poll:
                              case .news:
                                {
                                  if (!context.mounted ||
                                      thread is! InformationThreadPreview) {
                                    return;
                                  }

                                  final cachedValue = session
                                      .getCachedValue<News?>(
                                        .NEWS,
                                        thread.visualId,
                                      );

                                  if (cachedValue == null || cachedValue.read) {
                                    return;
                                  }

                                  await session.access(
                                    ChangeNewsStateAccessor(
                                      updatesToPerform: {
                                        cachedValue: const .new(
                                          read: true,
                                          onlyMarkedRead: true,
                                          deleted: null,
                                          answersToChange: {},
                                        ),
                                      },
                                    ),
                                  );
                                }
                              case .discussion:
                                {
                                  throw UnimplementedError();
                                }
                            }
                          },
                          debugLabel:
                              'Retrieve news and discussion data from cache.',
                        );

                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: .floating,
                            content: Text(context.l10n.markedThreadRead),
                          ),
                        );

                        await reload();
                      },
                      onPressed: () async {
                        await context.ar.runTask(
                          context: context,
                          channels: const {},
                          callback: (session) async {
                            switch (thread.commType) {
                              case .poll:
                              case .news:
                                {
                                  if (!context.mounted ||
                                      thread is! InformationThreadPreview) {
                                    return;
                                  }

                                  final found = session.getCachedValue<News?>(
                                    .NEWS,
                                    thread.visualId,
                                  );

                                  if (found == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: .floating,
                                        content: Text(
                                          context.l10n.threadMissing,
                                        ),
                                      ),
                                    );

                                    return;
                                  }

                                  Navigator.push(
                                    context,

                                    MaterialPageRoute(
                                      builder: (context) => NewsScreen(
                                        mode: thread.mode,
                                        news: found,

                                        deleteNews: () {
                                          throw UnimplementedError();
                                        },
                                      ),
                                    ),
                                  );
                                }
                              case .discussion:
                                {
                                  final node = session
                                      .getCachedValue<DiscussionRootNode?>(
                                        .DISCUSSION_NODE,
                                        thread.visualId,
                                      );

                                  if (!context.mounted) return;

                                  if (node == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        behavior: .floating,
                                        content: Text(
                                          context.l10n.threadMissing,
                                        ),
                                      ),
                                    );

                                    return;
                                  }

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) {
                                        return DiscussionScreen(node: node);
                                      },
                                    ),
                                  );
                                }
                            }
                          },
                          debugLabel:
                              'Retrieve news and discussion data from cache.',
                        );
                      },
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<List<CommunicationThreadPreview>> _loadThreads(
    RemoteSession session,
    CommunicationType type,
  ) async {
    switch (type) {
      case .poll:
      case .news:
        {
          final newsPage = await session.access(
            const NewsPageAccessor.defaultMode(),
          );

          final threads = newsPage.collections
              .map(
                (collection) => collection.news.map(
                  (e) => InformationThreadPreview(
                    title: e.label,
                    category: e.category?.label,
                    publishDate: e.creationTime,
                    commType: e.isPoll ? .poll : .news,
                    authorName: e.author,
                    visualId: e.visualId,
                    read: e.read,
                    hasAttachment: e.previewData?.withAttachments ?? false,
                    mode: collection.mode,
                  ),
                ),
              )
              .fold(
                <InformationThreadPreview>[],
                (previousValue, element) => previousValue..addAll(element),
              )
              .toList(growable: false);

          return threads;
        }
      case .discussion:
        {
          final page = await session.access(
            const DiscussionPageAccessor(showRead: true, withMessages: true),
          );

          return page.discussions.mapL(
            (e) => DiscussionThreadPreview(
              title: e.subject,
              category: null,
              publishDate: e.parsedDateLabel,
              commType: .discussion,
              authorName: e.initiator ?? session.curResource.name,
              visualId: e.visualId,
              read: e.read,
              hasAttachment: false,
            ),
          );
        }
    }
  }

  @override
  Future<void> load(RemoteSession session) async {
    final threads = <CommunicationThreadPreview>[];

    final curPage = session.stack.clientSignature?.tab;
    final toLoad = filter.allowedTypes.toSet();

    // yield 0;

    // int loadedCount = 0;

    for (final commType in filter.allowedTypes.where(
      (element) => session.user.hasAccessToTab(element.pageId),
    )) {
      if (commType.pageId == curPage) {
        threads.addAll(await _loadThreads(session, commType));
        toLoad.remove(commType);
        // loadedCount++;
        // yield loadedCount / toLoad.length;
        break;
      }
    }

    for (final commType in toLoad) {
      threads.addAll(await _loadThreads(session, commType));
      // loadedCount++;
      // yield loadedCount / toLoad.length;
    }

    for (final thread in threads) {
      logger.info(
        'Thread "${thread.title ?? thread.authorName}": ${thread.visualId}==${thread.visualId} ${session.getCachedValue<News?>(.NEWS, thread.visualId) == null ? 'new entry' : 'already exists'}',
      );
    }

    // Supposed to be 1 anyways but just to be sure...
    // yield 1;

    threads.sort((a, b) => b.publishDate.compareTo(a.publishDate));
    if (mounted) setState(() => this.threads = threads);
  }
}
