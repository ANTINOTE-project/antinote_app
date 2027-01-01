import 'package:antinote_app/ui/utils/utils.dart';
import 'package:material_ui/material_ui.dart';

class SubtitleAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SubtitleAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.titleStyle,
    this.bottom,
    this.implyLeading = false,
  });

  final String title;
  final String? subtitle;
  final TextStyle? titleStyle;

  final PreferredSizeWidget? bottom;

  final bool implyLeading;

  static const _height = 128.0;

  @override
  Size get preferredSize =>
      bottom == null ? const .fromHeight(72.0) : const .fromHeight(_height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: implyLeading,
      toolbarHeight: _height,
      titleSpacing: ModalRoute.of(context)?.impliesAppBarDismissal ?? false
          ? 0
          : null,
      title: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: .ellipsis,
            style: titleStyle ?? context.tt.titleLargeEmphasized,
          ),

          if (subtitle case final subtitle?)
            Text(
              subtitle,
              maxLines: 2,
              overflow: .ellipsis,
              style: context.tt.bodySmall?.copyWith(
                color: context.c.onSurfaceVariant,
              ),
            ),
        ],
      ),
      bottom: bottom,
    );
  }
}
