import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/text_icon.dart';
import 'package:collection/collection.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showClassModal(BuildContext context, Class defaultClass) async {
  final clazzCallback = context.ar.runTask<Class?>(
    debugLabel: 'Fetch detailed data about class',
    context: context,

    callback: (session) async {
      final latestClass = session.getCachedValue<Class?>(
        .CLAZZ,
        defaultClass.visualId,
      );

      if (latestClass == null) return null;

      return (await session.access(
        ClassContentAccessor(
          classToAccess: latestClass,
          resource: session.curResource,
          withStudentCount: true,
          withStudentList: true,
        ),
      )).firstWhereOrNull((element) => element.id == latestClass.id);
    },
  );

  await showModalBottomSheet(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => _Modal(
      classStream: Stream.fromFuture(clazzCallback),
      baseClass: defaultClass,
    ),
  );
}

class _Modal extends StatefulWidget {
  const _Modal({required this.classStream, required this.baseClass});

  final Stream<Class?> classStream;
  final Class baseClass;

  @override
  State<_Modal> createState() => _ModalState();
}

class _ModalState extends State<_Modal> {
  static const double _maxSize = .88;
  static const List<double> _snapSizes = [.4, .5, .6, _maxSize];

  final DraggableScrollableController _sheet = DraggableScrollableController();

  double? _contentSize;

  void _onContentMeasured(double contentHeight) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_sheet.isAttached || _sheet.size == 0) return;

      final availableHeight = _sheet.pixels / _sheet.size;
      final contentSize = (contentHeight / availableHeight).clamp(
        0.0,
        _maxSize,
      );

      if (_contentSize != null && (_contentSize! - contentSize).abs() < .005) {
        return;
      }
      setState(() => _contentSize = contentSize);
    });
  }

  @override
  void dispose() {
    _sheet.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minSize = _contentSize ?? .25;

    return StreamBuilder(
      stream: widget.classStream,
      builder: (context, asyncSnapshot) {
        final clazz = asyncSnapshot.data ?? widget.baseClass;

        return DraggableScrollableSheet(
          controller: _sheet,
          expand: false,
          snap: true,
          minChildSize: minSize,
          initialChildSize: minSize > .5 ? minSize : .5,
          snapSizes: _snapSizes
              .where((size) => size > minSize)
              .toList(growable: false),
          maxChildSize: _maxSize,
          snapAnimationDuration: const .new(milliseconds: 250),

          builder: (context, controller) {
            final contents = Map.fromEntries(
              ClassHelpers.contentPriorities.map(
                (e) => MapEntry(e, <ClassContent>[]),
              ),
            );

            for (final content in clazz.contents) {
              contents[content.runtimeType]?.add(content);
            }

            final sortedContentCategories =
                contents.entries
                    .where((element) => element.value.isNotEmpty)
                    .toList(growable: false)
                  ..sort(
                    (a, b) => ClassHelpers.contentPriorities
                        .indexOf(a.key)
                        .compareTo(
                          ClassHelpers.contentPriorities.indexOf(b.key),
                        ),
                  );

            final scheme = Utils.buildColorScheme(context, clazz.accentColor);

            final List<String?> subtitles = [
              clazz.studentCountString,
              clazz.status,
            ];
            final List<String> presentSubtitles = subtitles
                .whereType<String>()
                .toList(growable: false);

            return CustomScrollView(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              controller: controller,

              slivers: [
                SliverPadding(
                  padding: const .symmetric(horizontal: 12),

                  sliver: SliverMainAxisGroup(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            Text(
                              clazz.classTitle(context),
                              style: context.tt.classTitle,
                              textAlign: .center,
                            ),
                            AnimatedOpacity(
                              opacity: presentSubtitles.isEmpty ? 0 : 1,
                              duration: const .new(milliseconds: 300),
                              curve: Curves.fastOutSlowIn,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    for (final subtitle in subtitles)
                                      WidgetSpan(
                                        child: AnimatedOpacity(
                                          duration: const .new(
                                            milliseconds: 300,
                                          ),
                                          curve: Curves.fastOutSlowIn,
                                          opacity: subtitle == null ? 0 : 1,
                                          child: AnimatedSize(
                                            duration: const .new(
                                              milliseconds: 300,
                                            ),
                                            curve: Curves.fastOutSlowIn,
                                            alignment:
                                                presentSubtitles.singleOrNull ==
                                                    subtitle
                                                ? .center
                                                : presentSubtitles
                                                          .firstOrNull ==
                                                      subtitle
                                                ? .centerRight
                                                : (presentSubtitles
                                                              .firstOrNull ==
                                                          subtitle
                                                      ? .centerLeft
                                                      : .center),
                                            child: Container(
                                              constraints: subtitle == null
                                                  ? const .new(maxWidth: 0)
                                                  : null,
                                              child: Text(
                                                '${presentSubtitles.firstOrNull != subtitle ? ' ' : ''}$subtitle${presentSubtitles.lastOrNull != subtitle ? ' •' : ''}',
                                                maxLines: 1,
                                                overflow: .clip,
                                                style: context.tt.classSubtitle,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                    if (presentSubtitles.isEmpty)
                                      const TextSpan(text: 'xxx'),
                                  ],
                                ),
                                style: context.tt.classSubtitle,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SliverPadding(padding: .only(top: 12)),

                      ListWidget(
                        physics: const NeverScrollableScrollPhysics(),
                        items: sortedContentCategories,

                        itemBuilder: (context, item, borderRadius) {
                          return TileWidget(
                            borderRadius: borderRadius,
                            backgroundColor: scheme.primaryContainer,

                            leading: Icon(item.value.first.icon),
                            title: Text(item.value.first.label(context)!),

                            subtitle: Wrap(
                              spacing: 6,

                              children: [
                                for (final child in item.value)
                                  Text(
                                    child.data ?? context.l10n.contentUnknowns,
                                    style: TextStyle(
                                      color: scheme.primary,
                                      fontWeight: .w800,
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),

                      if (clazz.contents.any(
                        (element) => element is VirtualClassroomContent,
                      ))
                        SliverPadding(
                          padding: const .only(top: 12),
                          sliver: SliverToBoxAdapter(
                            child: Column(
                              children: [
                                TextIcon(
                                  label: context.l10n.contentVirtualClassrooms,
                                  icon: HugeIconsSolid.computerVideoCall,
                                ),
                                ListWidget(
                                  shrinkWrap: true,
                                  isSliver: false,
                                  physics: const NeverScrollableScrollPhysics(),
                                  items: clazz.contents
                                      .whereType<VirtualClassroomContent>()
                                      .toList(growable: false),

                                  itemBuilder: (context, item, borderRadius) {
                                    return TileWidget(
                                      borderRadius: borderRadius,
                                      backgroundColor: scheme.primaryContainer,

                                      leading: const Icon(
                                        HugeIconsSolid.link01,
                                      ),
                                      title: Text(
                                        item.value.comment ??
                                            item.value.linkLabel,
                                      ),
                                      subtitle: item.value.comment != null
                                          ? Text(item.value.linkLabel)
                                          : null,
                                      trailing: const Icon(
                                        HugeIconsSolid.arrowRight01,
                                      ),

                                      onPressed: () {
                                        launchUrl(
                                          item.value.url,
                                          mode: .externalApplication,
                                        );
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),

                      const SliverPadding(padding: .symmetric(vertical: 6)),

                      SliverToBoxAdapter(
                        child: Row(
                          mainAxisAlignment: .spaceAround,

                          children: [
                            Text(
                              clazz.startDate.asLongNumericDate(),
                              textAlign: .center,
                              style: TextStyle(
                                color: context.c.onSurface,
                                fontWeight: .bold,
                              ),
                            ),

                            Text(
                              '${clazz.startDate.asNumericTime()} - ${clazz.endDate.asNumericTime()}',
                              textAlign: .center,
                              style: TextStyle(
                                color: context.c.onSurface,
                                fontWeight: .bold,
                              ),
                            ),

                            Text(
                              Formatters.formatDuration(
                                clazz.endDate.difference(clazz.startDate),
                              ),
                              textAlign: .center,
                              style: TextStyle(
                                color: context.c.onSurface,
                                fontWeight: .bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Measures the total height of the slivers above.
                SliverLayoutBuilder(
                  builder: (context, constraints) {
                    _onContentMeasured(constraints.precedingScrollExtent);
                    return const SliverToBoxAdapter();
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
