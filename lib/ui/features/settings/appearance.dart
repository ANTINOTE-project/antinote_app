import 'package:antinote_app/ui/features/settings/screen.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/pressable.dart';
import 'package:antinote_app/ui/widgets/text_icon.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class Appearance extends StatelessWidget {
  const Appearance({super.key});

  @override
  Widget build(BuildContext context) {
    return const SliverMainAxisGroup(slivers: [_Theme(), _Others()]);
  }
}

class _Theme extends StatefulWidget {
  const new();

  @override
  State<_Theme> createState() => _ThemeState();
}

class _ThemeState extends State<_Theme> {
  @override
  Widget build(BuildContext context) {
    final isDynamic = context.s.appearance.isDynamic;

    return SliverMainAxisGroup(
      slivers: [
        TextIcon.sliver(
          icon: HugeIconsSolid.paintBoard,
          label: context.l10n.theme,
        ),

        ListWidget.list(
          items: [
            TileWidgetData(
              padding: .zero,

              title: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: isDynamic ? 0.4 : 1,

                child: SingleChildScrollView(
                  scrollDirection: .horizontal,
                  padding: const .symmetric(horizontal: 16, vertical: 14),

                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),

                  child: Row(
                    spacing: 12,
                    children: [
                      for (final appColor in AppColor.values)
                        _ThemePreview(
                          label: appColor.label(context.l10n),
                          seed: appColor.color,
                          isSelected:
                              appColor.color == context.s.appearance.seedColor,
                          onPressed: isDynamic
                              ? null
                              : () async {
                                  await context.s.appearance.setSeedColor(
                                    appColor.color,
                                  );
                                  if (mounted) setState(() {});
                                },
                        ),
                    ],
                  ),
                ),
              ),
            ),

            TileWidgetData(
              title: Text(context.l10n.deviceTheme),
              subtitle: Text(context.l10n.deviceThemeDescription, maxLines: 3),
              switchValue: isDynamic,
              onSwitchChanged: (value) async {
                await context.s.appearance.setIsDynamic(value);

                if (context.mounted) {
                  setState(() {});
                }
              },
            ),
          ],
        ),

        const SliverPadding(padding: .only(bottom: 16)),
      ],
    );
  }
}

class _ThemePreview extends StatelessWidget {
  const _ThemePreview({
    required this.label,
    required this.seed,
    required this.isSelected,
    required this.onPressed,
  });

  final String label;
  final Color seed;
  final bool isSelected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Theme.of(context).brightness,
    );

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: onPressed != null,

      child: Pressable(
        hasVisuals: false,
        onPressed: onPressed,

        child: Column(
          spacing: 6,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              width: 72,
              height: 96,
              padding: const .all(3),
              decoration: BoxDecoration(
                borderRadius: .circular(18),
                border: .all(
                  color: isSelected ? context.c.primary : Colors.transparent,
                  width: 2,
                ),
              ),

              child: Container(
                padding: const .all(8),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: .circular(13),
                ),

                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 5,
                  children: [
                    _Bar(scheme.primary, 30, 8),
                    _Bar(scheme.secondaryContainer, double.infinity, 18),
                    _Bar(scheme.onSurfaceVariant.withAlpha(90), 34, 4),

                    const Spacer(),

                    Align(
                      alignment: .centerRight,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: .circle,
                        ),
                        child: isSelected
                            ? Icon(
                                Icons.check_rounded,
                                size: 14,
                                color: scheme.onPrimary,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Text(
              label,
              style: context.tt.bodySmall?.copyWith(
                fontWeight: isSelected ? .w700 : .w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class const _Bar(final Color color, final double width, final double height)
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: .circular(4)),
    );
  }
}

class _Others extends StatefulWidget {
  const new();

  @override
  State<_Others> createState() => _OthersState();
}

class _OthersState extends State<_Others> {
  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        TextIcon.sliver(
          icon: HugeIconsSolid.eye,
          label: context.l10n.appearance,
        ),

        ListWidget.list(
          items: [
            TileWidgetData(
              title: Text(context.l10n.showProfilePicture),
              subtitle: Text(
                context.l10n.showProfilePictureDescription,
                maxLines: 3,
              ),
              switchValue: context.s.appearance.showProfilePicture,
              onSwitchChanged: (value) async {
                await context.s.appearance.setShowProfilePicture(value);

                if (context.mounted) {
                  setState(() {});
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
