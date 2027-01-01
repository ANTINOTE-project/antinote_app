import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/attachment.dart';
import 'package:antinote_app/ui/widgets/bottom_padding.dart';
import 'package:antinote_app/ui/widgets/field.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/remote_html.dart';
import 'package:flutter/foundation.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class DiscussionScreen extends StatefulWidget {
  const DiscussionScreen({super.key, required this.node});

  final DiscussionRootNode node;

  @override
  State<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends State<DiscussionScreen>
    with PageMixin<DiscussionScreen>, TabMixin<DiscussionScreen> {
  late List<DiscussionMessage> _messages;

  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Future<void> load(RemoteSession session) async {
    final discussion = await session.access(
      DiscussionAccessor(node: widget.node),
    );

    _messages = [...discussion.messages]
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  void _showUnavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: .floating,
        content: Text(context.l10n.communicationUnavailable),
      ),
    );
  }

  static bool _startsBlock(DiscussionMessage a, DiscussionMessage b) {
    return !DateUtils.isSameDay(a.date, b.date) ||
        b.date.difference(a.date) > const Duration(minutes: 15);
  }

  bool _sameGroup(DiscussionMessage a, DiscussionMessage b) {
    return !_startsBlock(a, b) &&
        a.isSelfCreator == b.isSelfCreator &&
        a.leftPublic == b.leftPublic;
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    return Column(
      children: [
        AppBar(
          title: Tooltip(
            message: widget.node.subject,
            child: Text(widget.node.subject, maxLines: 2, overflow: .ellipsis),
          ),

          notificationPredicate: appBarNotificationPredicate,

          actions: [
            IconButton(
              onPressed: _showUnavailable,
              icon: const Icon(HugeIconsSolid.delete01),
            ),

            IconButton(
              onPressed: _showUnavailable,
              icon: Icon(
                widget.node.read
                    ? HugeIconsSolid.checkUnread01
                    : HugeIconsSolid.checkUnread02,
              ),
            ),
          ],
        ),

        Expanded(
          child: buildLoadingIndicator(
            slivers: [
              SliverPadding(
                padding: const .symmetric(horizontal: 12, vertical: 8),

                sliver: SliverList.builder(
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    final previous = index == 0 ? null : _messages[index - 1];
                    final next = index == _messages.length - 1
                        ? null
                        : _messages[index + 1];

                    final newBlock =
                        previous == null || _startsBlock(previous, message);

                    final isFirst =
                        previous == null || !_sameGroup(previous, message);
                    final isLast = next == null || !_sameGroup(message, next);

                    return Column(
                      crossAxisAlignment: .stretch,

                      children: [
                        if (newBlock)
                          Padding(
                            padding: const .symmetric(vertical: 16),

                            child: Row(
                              spacing: 16,

                              children: [
                                const Expanded(child: Divider()),

                                Text(
                                  '${message.date.asRelativeDate(context)} • '
                                  '${message.date.asNumericTime()}',
                                  style: context.tt.labelSmall?.copyWith(
                                    fontWeight: .w800,
                                    color: context.c.outline,
                                  ),
                                ),

                                const Expanded(child: Divider()),
                              ],
                            ),
                          ),

                        Padding(
                          padding: .only(
                            top: !isFirst ? 2 : (newBlock ? 0 : 14),
                          ),

                          child: _MessageBubble(
                            message: message,
                            isFirst: isFirst,
                            isLast: isLast,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              const BottomPadding(padding: 16),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: super.build(context)),

          // TODO: Remove the kDebugMode flag.
          if (widget.node.withResponse && !widget.node.closed && kDebugMode)
            SafeArea(
              top: false,

              child: Padding(
                padding: const .fromLTRB(12, 8, 12, 8),

                child: Row(
                  spacing: 8,

                  children: [
                    Expanded(
                      child: FieldWidget(
                        controller: _controller,
                        hintText: context.l10n.discussionReplyHint,
                        inputAction: .newline,
                        onSubmitted: (_) => _showUnavailable(),
                        maxLines: 3,
                        minLines: 1,
                      ),
                    ),

                    IconButton.filled(
                      onPressed: _showUnavailable,
                      icon: const Icon(HugeIconsSolid.sent),
                      style: IconButton.styleFrom(
                        fixedSize: const Size.square(51),
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(17),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.isFirst,
    required this.isLast,
  });

  final DiscussionMessage message;
  final bool isFirst;
  final bool isLast;

  BorderRadius _radius({required bool joinedTop, required bool joinedBottom}) {
    final isMine = message.isSelfCreator;
    final top = joinedTop ? ListWidget.defaultRadius : ListWidget.radius;
    final bottom = joinedBottom ? ListWidget.defaultRadius : ListWidget.radius;

    return .only(
      topLeft: isMine ? ListWidget.radius : top,
      bottomLeft: isMine ? ListWidget.radius : bottom,
      topRight: isMine ? top : ListWidget.radius,
      bottomRight: isMine ? bottom : ListWidget.radius,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMine = message.isSelfCreator;
    final attachments = message.attachments;
    final maxWidth = MediaQuery.sizeOf(context).width * 0.85;

    final hasText = message.content.trim().isNotEmpty;

    final background = isMine
        ? context.c.primary
        : context.c.surfaceContainerHigh;
    final foreground = isMine ? context.c.onPrimary : context.c.onSurface;

    final textStyle = TextStyle(color: foreground, fontWeight: .w500);
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: isMine ? .end : .start,
      spacing: 2,

      children: [
        if (isFirst && !isMine)
          Padding(
            padding: const .only(left: 12, right: 12, bottom: 2),

            child: Text(
              message.leftPublic,
              style: context.tt.labelMedium?.copyWith(
                fontWeight: .w800,
                color: context.c.primary,
              ),
            ),
          ),

        for (final (index, attachment) in attachments.indexed)
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),

            child: IntrinsicWidth(
              child: AttachmentItemWidget(
                attachment: attachment,
                boxedIcon: true,
                backgroundColor: context.c.surfaceContainerHigh,
                borderRadius: _radius(
                  joinedTop: !isFirst || index > 0,
                  joinedBottom:
                      !isLast || hasText || index < attachments.length - 1,
                ),
              ),
            ),
          ),

        if (hasText)
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),

            child: Container(
              padding: const .symmetric(horizontal: 18, vertical: 12),

              decoration: BoxDecoration(
                color: background,
                borderRadius: _radius(
                  joinedTop: !isFirst || attachments.isNotEmpty,
                  joinedBottom: !isLast,
                ),
              ),

              child: message.isHTML
                  ? Theme(
                      data: theme.copyWith(
                        colorScheme: theme.colorScheme.copyWith(
                          primary: foreground,
                        ),
                      ),
                      child: RemoteHtml(
                        rawHtml: message.content,
                        style: textStyle,
                      ),
                    )
                  : SelectableText(message.content, style: textStyle),
            ),
          ),
      ],
    );
  }
}
