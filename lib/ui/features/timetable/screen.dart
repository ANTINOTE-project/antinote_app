import 'dart:async';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/features/timetable/events/block.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:antinote_app/ui/widgets/loading_custom_scroll_view.dart';
import 'package:collection/collection.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

typedef DisplayWindow = ({DateTime startTime, DateTime endTime});
typedef Classes = Map<DateTime, ValueNotifier<DayBlocks?>>;

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  Future<Map<DateTime, DayBlocks>> update(
    RemoteSession session,
    DateRange days,
    List<Date> dayList,
    bool forceReload,
  ) async {
    final loadedDays = {for (final day in dayList) day: <Class>[]};

    for (final clazz in (await session.access(
      TimetableAccessor.forRange(
        resource: session.curResource,
        from: days.start,
        to: days.end,
      ),
    )).classes) {
      loadedDays[clazz.startDate.toDay()]!.add(clazz);
    }

    return loadedDays.map(
      (key, value) => MapEntry(
        key,
        blocksForDay(eventsForDay(value, session.instance), session.instance),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TimetableDisplay(updateBlocks: update);
  }
}

class const TimetableDisplay({
  super.key,
  final List<WeekMappedViewConfiguration> configurations =
      WeekMappedViewConfiguration.defaultConfigs,

  required final Future<Map<DateTime, DayBlocks>> Function(
    RemoteSession session,
    DateRange days,
    List<Date> businessDays,
    bool forceReload,
  )
  updateBlocks,

  final Date? baseDate,

  final bool scrollable = true,
  final bool resize = false,
  final bool transparent = false,
  final bool normalPicker = true,
}) extends StatefulWidget {
  @override
  State<TimetableDisplay> createState() => _TimetableDisplayState();
}

class _TimetableDisplayState extends State<TimetableDisplay>
    with PageMixin<TimetableDisplay>, TabMixin<TimetableDisplay> {
  late SpecificInstanceParameters _scheduleDisplayData;
  late WeekMappedViewConfiguration _currentConfiguration;
  late List<DateRange> _currentGroups;
  final Classes _blocks = {};

  int? latestLoadedPage;

  PageController? _pageController;

  bool _animating = false;
  final ValueNotifier<int?> _lastPageNotifier = ValueNotifier(null);

  Future<void> _animateToDay(Date day) async {
    final index = _currentGroups.indexWhere((element) => element.contains(day));

    _animating = true;

    await _pageController?.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );

    _animating = false;

    reload();
  }

  void _onPageDrag() {
    final curPage = _pageController?.page?.round();
    if (curPage == null) return;

    _lastPageNotifier.value ??= curPage;

    if (_lastPageNotifier.value != curPage) {
      _lastPageNotifier.value = curPage;

      reload();
    }
  }

  Future<void> _updateClasses(
    DateRange days, {
    RemoteSession? session,
    required bool forceReload,
  }) async {
    final dayList = days.listDays();

    for (final day in days.listDays()) {
      if (!_scheduleDisplayData.isBusinessDay(day)) {
        _blocks[day]!.value = [];

        dayList.removeWhere((element) => element.isAtSameMomentAs(day));
      }
    }

    if (dayList.isEmpty) return;
    if (_animating) return;

    late final Map<DateTime, DayBlocks> result;

    if (session != null) {
      result = await widget.updateBlocks(session, days, dayList, forceReload);
    } else {
      result = await context.ar.runTask(
        context: context,
        callback: (session) async =>
            await widget.updateBlocks(session, days, dayList, forceReload),
        retry: true,
        debugLabel: 'Fetch classes for ${days.toString()}',
      );
    }

    for (final entry in result.entries) {
      _blocks[entry.key]?.value = entry.value;
    }
  }

  Holiday? _getHolidayForDay(DateTime day) {
    return _scheduleDisplayData.holidays.firstWhereOrNull(
      (element) => element.contains(day),
    );
  }

  @override
  void dispose() {
    _pageController?.removeListener(_onPageDrag);
    super.dispose();
  }

  Widget _pageBuilder(BuildContext context, int index) {
    final dayGroup = _currentGroups[index];
    final days = dayGroup.listDays();

    final window = findDisplayWindow(days);

    return ValueListenableBuilder(
      valueListenable: _blocks[days.first]!,

      builder: (context, _, _) {
        final allEmpty = days.every(
          (day) => _blocks[day]!.value?.isEmpty ?? false,
        );

        final anyLoading = days.any((day) => _blocks[day]!.value == null);

        final Widget partialChild;

        if (anyLoading) {
          // we already got the refresh indicator spinning
          partialChild =
              widget.resize &&
                  latestLoadedPage != null &&
                  latestLoadedPage != index
              ? Visibility(
                  visible: false,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: _pageBuilder(context, latestLoadedPage!),
                )
              : const Center(child: LoadingWidget());
        } else {
          latestLoadedPage = index;

          if (allEmpty) {
            final holiday = _getHolidayForDay(days.first);

            partialChild = Center(
              child: Column(
                mainAxisAlignment: .center,
                spacing: 6,
                children: [
                  Icon(
                    holiday == null
                        ? HugeIconsSolid.calendar04
                        : HugeIconsSolid.beach,
                    color: context.c.outline,
                    size: 44,
                  ),
                  Text(
                    holiday?.name ?? context.l10n.noCourseToday,
                    textAlign: .center,
                    style: TextStyle(
                      fontWeight: .bold,
                      color: context.c.outline,
                    ),
                  ),
                ],
              ),
            );
          } else {
            final child = Column(
              children: [
                if (window != null)
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        flex: 15,
                        child: FittedBox(
                          fit: .scaleDown,
                          alignment: .bottomCenter,
                          child: Text(
                            window.startTime.asNumericTime(),
                            textAlign: .center,
                            style: context.tt.timeColumnText,
                          ),
                        ),
                      ),
                      const Expanded(flex: 85, child: SizedBox.shrink()),
                    ],
                  ),
                IntrinsicHeight(
                  child: Row(
                    spacing: 8,
                    children: [
                      if (window != null)
                        Flexible(
                          flex: days.length * 15,
                          child: _buildTimeColumn(context, window, days),
                        ),

                      for (final day in days)
                        Expanded(
                          flex: 85,
                          child: ValueListenableBuilder(
                            valueListenable: _blocks[day]!,
                            builder: (context, dayClasses, child) {
                              if (dayClasses == null) {
                                return const LoadingWidget();
                              }
                              if (dayClasses.isEmpty || window == null) {
                                return const SizedBox.shrink();
                              }

                              return _buildEventsColumn(
                                context,
                                day,
                                window,
                                dayClasses,
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
                if (window != null)
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        flex: 15,
                        child: FittedBox(
                          fit: .scaleDown,
                          alignment: .topCenter,
                          child: Text(
                            window.endTime.asNumericTime(),
                            textAlign: .center,
                            style: context.tt.timeColumnText,
                          ),
                        ),
                      ),
                      const Expanded(flex: 85, child: SizedBox.shrink()),
                    ],
                  ),
              ],
            );

            if (widget.scrollable) {
              partialChild = Align(
                alignment: .topCenter,
                child: LoadingCustomScrollView(
                  onRefresh: plainRefresh,
                  slivers: [
                    if (widget.transparent)
                      SliverToBoxAdapter(child: child)
                    else
                      SliverPadding(
                        padding: .only(
                          bottom: MediaQuery.paddingOf(context).bottom + 20,
                          right: 12,
                        ),
                        sliver: SliverToBoxAdapter(child: child),
                      ),
                  ],
                ),
              );
            } else if (!widget.resize) {
              partialChild = Padding(
                padding: .only(
                  bottom: MediaQuery.paddingOf(context).bottom + 20,
                  right: 12,
                ),
                child: child,
              );
            } else {
              partialChild = child;
            }
          }
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.fastOutSlowIn,
          child: partialChild,
        );
      },
    );
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    ensureCorrectConfiguration();

    final Widget child;

    if (widget.resize) {
      child = ExpandablePageView.builder(
        itemCount: _currentGroups.length,
        controller: _pageController,
        itemBuilder: _pageBuilder,
        animationCurve: Curves.fastOutSlowIn,
      );
    } else {
      child = PageView.builder(
        itemCount: _currentGroups.length,
        controller: _pageController,
        itemBuilder: _pageBuilder,
      );
    }

    final appBar = _buildAppBar(context);

    if (widget.resize) {
      return Column(mainAxisSize: .min, children: [appBar, child]);
    }

    return Scaffold(
      backgroundColor: widget.transparent ? Colors.transparent : null,
      appBar: appBar,
      body: child,
    );
  }

  @override
  Widget buildLoading(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    double? progress,
  ) {
    if (!widget.resize) {
      return super.buildLoading(context, buildLoadingIndicator, progress);
    }

    return const Padding(padding: EdgeInsets.all(32), child: LoadingWidget());
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: widget.transparent ? Colors.transparent : null,
      surfaceTintColor: widget.transparent ? Colors.transparent : null,
      foregroundColor: widget.transparent ? Colors.transparent : null,
      centerTitle: true,
      title: ValueListenableBuilder(
        valueListenable: _lastPageNotifier,
        builder: (context, value, child) {
          final curPage = _currentGroups[value ?? _pageController!.initialPage];

          return TextButton(
            child: AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              alignment: .centerLeft,

              child: Row(
                mainAxisSize: .min,
                spacing: 8,

                children: [
                  const Icon(HugeIconsSolid.calendar03, size: 20),

                  Text(
                    curPage.pprint(context),
                    key: ValueKey(curPage.start),
                    overflow: .fade,
                    style: context.tt.titleMedium?.copyWith(
                      fontWeight: .w600,
                      color: context.c.primary,
                    ),
                  ),
                ],
              ),
            ),

            onPressed: () async {
              final selected = await showDatePicker(
                context: context,
                currentDate: curPage.start,
                firstDate: _scheduleDisplayData.firstDate,
                lastDate: _scheduleDisplayData.lastDate,
              );

              if (selected == null) return;

              _animateToDay(selected.copyWith(isUtc: true).toDay());
            },
          );
        },
      ),
    );
  }

  DisplayWindow? findDisplayWindow(List<DateTime> days) {
    DateTime? start;
    DateTime? end;

    for (final day in days) {
      for (final block in _blocks[day]!.value ?? <Block>[]) {
        final startTime = block.startTime.toTime();
        final endTime = block.endTime.toTime();

        if (start == null || startTime.isBefore(start)) {
          start = startTime;
        }
        if (end == null || endTime.isAfter(end)) {
          end = endTime;
        }
      }
    }

    if (start == null || end == null) return null;

    return (startTime: start, endTime: end);
  }

  Widget _buildTimeColumn(
    BuildContext context,
    DisplayWindow window,
    List<DateTime> days,
  ) {
    final displays = <Widget>[];
    int? lastApplied;

    final borderSide = BorderSide(color: context.c.outlineVariant);

    for (int i = 0; i < _scheduleDisplayData.starts.length; i++) {
      final curSlot = _scheduleDisplayData.starts[i];
      final curEndSlot = _scheduleDisplayData.endings[i];

      if (!curEndSlot.timing.isAfter(window.startTime) ||
          !curSlot.timing.isBefore(window.endTime)) {
        continue;
      }

      final nexSlot = _scheduleDisplayData.starts.elementAtOrNull(i + 1);
      final prevEndSlot = i == 0
          ? null
          : _scheduleDisplayData.endings.elementAtOrNull(i - 1);

      final from = lastApplied == null
          ? window.startTime
          : _scheduleDisplayData.endings[lastApplied].timing;
      final diffValue = curSlot.timing.difference(from).inMinutes;
      if (diffValue > 0) {
        displays.add(Expanded(flex: diffValue, child: const SizedBox.expand()));
      }

      final value = curEndSlot.timing.difference(curSlot.timing).inMinutes;

      final isStartEdge = curSlot.timing == window.startTime;
      final showStart =
          !isStartEdge &&
          (curSlot.active ||
              lastApplied == null ||
              (prevEndSlot != null &&
                  prevEndSlot.timing == curSlot.timing &&
                  prevEndSlot.active));

      final isEndEdge = curEndSlot.timing == window.endTime;
      final isLast =
          nexSlot == null || !nexSlot.timing.isBefore(window.endTime);
      final showEnd =
          !isEndEdge &&
          !isLast &&
          curEndSlot.active &&
          nexSlot.timing != curEndSlot.timing;

      displays.add(
        Expanded(
          flex: value,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                top: showStart || isStartEdge ? borderSide : .none,
                bottom: showEnd || isEndEdge ? borderSide : .none,
              ),
            ),
            padding: const .symmetric(horizontal: 5),
            child: SizedBox(
              width: .infinity,
              child: Column(
                children: [
                  if (showStart)
                    FittedBox(
                      alignment: .topCenter,
                      fit: .scaleDown,
                      child: Text(
                        curSlot.label,
                        maxLines: 1,
                        textAlign: .center,
                        style: context.tt.timeColumnText,
                      ),
                    ),

                  const Spacer(),

                  if (showEnd)
                    FittedBox(
                      alignment: .bottomCenter,
                      fit: .scaleDown,
                      child: Text(
                        curEndSlot.label,
                        maxLines: 1,
                        textAlign: .center,
                        style: context.tt.timeColumnText,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );

      lastApplied = i;
    }

    if (lastApplied != null) {
      final value = window.endTime
          .difference(_scheduleDisplayData.endings[lastApplied].timing)
          .inMinutes;
      if (value > 0) {
        displays.add(Expanded(flex: value, child: const SizedBox.expand()));
      }
    }

    return Column(children: displays);
  }

  Widget _buildEventsColumn(
    BuildContext context,
    DateTime day,
    DisplayWindow window,
    DayBlocks blocks,
  ) {
    // TODO: Add spacing between events

    final displays = <Widget>[];
    DateTime curTime = day.copyWith(
      hour: window.startTime.hour,
      minute: window.startTime.minute,
    );

    for (final block in blocks) {
      if (!curTime.isAtSameMomentAs(block.startTime)) {
        displays.add(
          Expanded(
            flex: block.startTime.difference(curTime).inMinutes,
            child: const SizedBox.expand(),
          ),
        );
      }

      final blockDuration = block.endTime.difference(block.startTime).inMinutes;

      if (blockDuration > 0) {
        displays.add(
          Expanded(
            flex: blockDuration,
            child: BlockWidget(block: block),
          ),
        );
      }

      curTime = block.endTime;
    }

    final endTime = day.copyWith(
      hour: window.endTime.hour,
      minute: window.endTime.minute,
    );

    if (!endTime.isAtSameMomentAs(curTime)) {
      displays.add(
        Expanded(
          flex: endTime.difference(curTime).inMinutes,
          child: const SizedBox.expand(),
        ),
      );
    }

    return Column(children: displays);
  }

  @override
  Set<String> get loadChannels => _animating ? {} : {'communication'};

  int ensureCorrectConfiguration() {
    final days = DateRange(
      start: _scheduleDisplayData.firstDate.toDay(),
      end: _scheduleDisplayData.lastDate.toDay(),
    ).listDays();

    final daysConfiguration = widget.configurations.pickConfig(context);
    final newGroups = daysConfiguration.daysToRangeList(
      days,
      _scheduleDisplayData,
    );

    int currentGroupIndex;

    if (_pageController == null ||
        !_pageController!.hasClients ||
        _pageController?.page == null) {
      _currentConfiguration = daysConfiguration;
      _currentGroups = newGroups;

      final selectedBaseDate =
          widget.baseDate ??
          _scheduleDisplayData.demoDateTime?.toDay() ??
          _scheduleDisplayData.nextBusinessDay;

      logger.info(
        'Initializing timetable with base date $selectedBaseDate, ${_pageController?.hasClients} ${_pageController?.positions.length}',
      );

      currentGroupIndex = _currentGroups.indexWhere((element) {
        return element.contains(selectedBaseDate);
      });

      if (currentGroupIndex == -1) {
        if (!selectedBaseDate.isAfter(_scheduleDisplayData.firstDate)) {
          currentGroupIndex = 0;
        } else {
          currentGroupIndex = _currentGroups.length - 1;
        }
      }
    } else {
      currentGroupIndex = _pageController!.page!.round();
    }

    if (daysConfiguration != _currentConfiguration) {
      final oldFocusedDays = _currentGroups[currentGroupIndex].listDays();
      final votes = <int, int>{};
      int? bestIndex;
      int bestVoteCount = 1;
      for (final oldDay in oldFocusedDays) {
        // Binary search is kinda redundant.
        // TODO Change it to a 2-phase binary search then a nudge for every other day.
        var min = 0;
        var max = newGroups.length;
        while (min < max) {
          var mid = min + ((max - min) >> 1);
          var element = newGroups[mid];
          if (element.contains(oldDay)) {
            if (votes.isEmpty) {
              bestIndex = mid;
            }

            votes[mid] = (votes[mid] ?? 0) + 1;

            break;
          } else if (oldDay.isAfter(element.end)) {
            min = mid + 1;
          } else {
            max = mid;
          }
        }
      }

      for (final MapEntry(key: index, value: voteCount) in votes.entries) {
        if (bestIndex == null || bestVoteCount < voteCount) {
          bestIndex = index;
          bestVoteCount = voteCount;
        }
      }

      currentGroupIndex = bestIndex ?? newGroups.length - 1;

      if (_pageController != null && _pageController!.hasClients) {
        _pageController!.jumpToPage(currentGroupIndex);
      }
    }

    _currentConfiguration = daysConfiguration;
    _currentGroups = newGroups;

    if (_pageController == null) {
      for (final day in days) {
        _blocks[day] = ValueNotifier(null);
      }

      _pageController = PageController(initialPage: currentGroupIndex);

      _pageController?.addListener(_onPageDrag);
    }

    return currentGroupIndex;
  }

  @override
  Future<void> load(RemoteSession session) async {
    _scheduleDisplayData = session.instance;

    final currentGroupIndex = ensureCorrectConfiguration();

    await _updateClasses(
      _currentGroups[currentGroupIndex],
      session: session,
      forceReload: loaded,
    );
  }
}
