import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class AttachmentItemWidget extends StatelessWidget {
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

      onPressed: () async {
        final url = switch (attachment) {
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

        await launchUrl(
          url,
          mode: LaunchMode.inAppBrowserView,
          browserConfiguration: const BrowserConfiguration(showTitle: true),
        );
      },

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
