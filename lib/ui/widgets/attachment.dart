import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/pressable.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:url_launcher/url_launcher.dart';

class AttachmentItemWidget extends StatefulWidget {
  const AttachmentItemWidget({
    super.key,
    required this.attachment,
    required this.borderRadius,
    required this.backgroundColor,
    this.foregroundColor,
    this.boxedIcon = false,
  });

  final Attachment attachment;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final Color? foregroundColor;
  final bool boxedIcon;

  @override
  State<AttachmentItemWidget> createState() => _AttachmentItemWidgetState();
}

class _AttachmentItemWidgetState extends State<AttachmentItemWidget>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => _hasPreview;

  Future<Uri>? _previewUrl;

  bool get _hasPreview => switch (widget.attachment) {
    FileAttachment(type: .image || .pdf) => true,
    _ => false,
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasPreview) _previewUrl ??= _resolveUrl();
  }

  @override
  void didUpdateWidget(AttachmentItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.attachment.visualId != widget.attachment.visualId) {
      _previewUrl = _hasPreview ? _resolveUrl() : null;
    }
  }

  Future<Uri> _resolveUrl() async {
    final attachment = widget.attachment;

    return switch (attachment) {
      LinkAttachment(url: final url) => Uri.parse(url),
      FileAttachment() => await context.ar.runTask(
        context: context,
        channels: {},
        callback: (session) async {
          final cachedAttachment = session.getCachedValue<FileAttachment>(
            .FILE_ATTACHMENT,
            attachment.visualId,
          );

          return await cachedAttachment.getLinkToAttachment(session);
        },
        debugLabel: 'Retrieves link from file',
      ),
    };
  }

  Future<void> _open() async {
    final url = await _resolveUrl();

    await launchUrl(
      url,
      mode: .inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(showTitle: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final tile = _AttachmentTile(
      attachment: widget.attachment,
      borderRadius: widget.borderRadius,
      backgroundColor: widget.backgroundColor,
      foregroundColor: widget.foregroundColor,
      boxedIcon: widget.boxedIcon,
      onPressed: _open,
    );

    if (!_hasPreview) return tile;

    return FutureBuilder<Uri>(
      future: _previewUrl,
      builder: (context, snapshot) {
        if (snapshot.hasError) return tile;

        return Pressable(
          borderRadius: widget.borderRadius,
          onPressed: _open,

          child: ClipRRect(
            borderRadius: widget.borderRadius,
            child: ColoredBox(
              color: widget.backgroundColor,
              child: SizedBox(
                width: 480,
                height: 360,

                child: switch ((widget.attachment, snapshot.data)) {
                  (_, null) => const Center(child: CircularProgressIndicator()),

                  (FileAttachment(type: .pdf), final url?) =>
                    PdfDocumentViewBuilder.uri(
                      url,
                      loadingBuilder: (context) {
                        return const Center(child: CircularProgressIndicator());
                      },

                      errorBuilder: (context, error, stackTrace) => Center(
                        child: Icon(
                          HugeIconsSolid.pdf02,
                          color: widget.foregroundColor,
                        ),
                      ),

                      builder: (context, document) {
                        return PdfPageView(document: document, pageNumber: 1);
                      },
                    ),

                  (_, final url?) => Image(
                    image: NetworkImage(url.toString()),
                    fit: .cover,
                    semanticLabel: widget.attachment.title,

                    loadingBuilder: (context, child, progress) =>
                        progress == null
                        ? child
                        : const Center(child: CircularProgressIndicator()),

                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          HugeIconsSolid.image01,
                          color: widget.foregroundColor,
                        ),
                      );
                    },
                  ),
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  const _AttachmentTile({
    required this.attachment,
    required this.borderRadius,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.boxedIcon,
    required this.onPressed,
  });

  final Attachment attachment;
  final BorderRadius borderRadius;
  final Color backgroundColor;
  final Color? foregroundColor;
  final bool boxedIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final icon = switch (attachment) {
      LinkAttachment() => HugeIconsSolid.link01,
      FileAttachment(type: final type) => switch (type) {
        .text => HugeIconsSolid.text,
        .pdf => HugeIconsSolid.pdf02,
        .archive => HugeIconsSolid.archive,
        .spreadsheet => HugeIconsSolid.googleSheet,
        .image => HugeIconsSolid.image01,
        .audio => HugeIconsSolid.audioWave01,
        .video => HugeIconsSolid.video01,
        .slides => HugeIconsSolid.slideshare,
        .geogebra => HugeIconsSolid.math,
        .other => HugeIconsSolid.documentAttachment,
      },
    };

    return TileWidget(
      borderRadius: borderRadius,
      backgroundColor: backgroundColor,
      padding: boxedIcon ? const .all(16) : null,

      onPressed: onPressed,

      leading: boxedIcon
          ? Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.c.primary,
                borderRadius: .circular(12),
              ),
              child: Icon(icon, size: 22, color: context.c.onPrimary),
            )
          : Icon(icon, color: foregroundColor),

      title: Text(
        attachment.title,
        maxLines: boxedIcon ? 1 : 3,
        overflow: .ellipsis,
        style: context.tt.labelLarge?.copyWith(
          color: foregroundColor,
          fontWeight: .w800,
        ),
      ),
    );
  }
}
