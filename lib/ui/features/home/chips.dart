import 'dart:typed_data';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/data.dart';
import 'package:antinote_app/data/src/home_page/manager.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/pressable.dart';
import 'package:collection/collection.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

final class const AvailableProfile({
  required final String name,
  required final Uint8List? picture,
  required final String? visualId,
  required final String? clazz,
});

class HomePageChips extends StatefulWidget {
  const HomePageChips({
    super.key,
    required this.account,
    required this.manager,
    required this.reloadPage,
  });

  final AntinoteAccount? account;
  final HomePageManager manager;
  final VoidCallback reloadPage;

  @override
  State<HomePageChips> createState() => _HomePageChipsState();
}

class _HomePageChipsState extends State<HomePageChips>
    with PageMixin<HomePageChips>, TabMixin<HomePageChips> {
  final GlobalKey _accountKey = GlobalKey(debugLabel: 'Home page account chip');

  List<AvailableProfile>? profiles;
  String? curProfileId;

  AvailableProfile? get curProfile {
    final selected = profiles?.firstWhereOrNull(
      (profile) => profile.visualId == curProfileId,
    );
    if (selected != null) return selected;

    final account = widget.account;
    if (account == null) return null;

    return .new(name: account.name, picture: null, visualId: null, clazz: null);
  }

  bool get _canPickProfile => loaded && (profiles?.length ?? 0) > 1;

  Widget _buildContent(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Colors.transparent,
          Colors.black,
          Colors.black,
          Colors.transparent,
        ],
        stops: [.0, .1, .9, 1.0],
      ).createShader(bounds),
      blendMode: .dstIn,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: .horizontal,
        padding: const .symmetric(horizontal: 24),
        child: Row(
          spacing: 8,
          children: [_buildAccountChip(context), _buildConfigurationChip()],
        ),
      ),
    );
  }

  Widget _buildAccountChip(BuildContext context) {
    final profile = curProfile;
    final hasNoPicture = loaded && profile != null && profile.picture == null;
    final showAvatar = context.s.appearance.showProfilePicture && !hasNoPicture;

    return HomePageChip(
      key: _accountKey,
      leading: showAvatar ? _ProfileAvatar(profile?.picture) : null,
      label: profile != null
          ? Text(profile.name, maxLines: 1)
          : const Skeletonizer(child: Text('no account')),
      trailing: AnimatedSize(
        duration: const .new(milliseconds: 250),
        curve: Curves.fastOutSlowIn,
        child: Icon(
          HugeIconsSolid.arrowDown01,
          size: (profiles?.length ?? 0) > 1 ? 18 : 0,
        ),
      ),
      onTap: _canPickProfile ? _pickProfile : null,
    );
  }

  Widget _buildConfigurationChip() {
    final configuration = widget.manager.initialized
        ? widget.manager.currentConfiguration
        : null;

    return HomePageChip(
      label: configuration != null
          ? Text(configuration.name)
          : const Skeletonizer(child: Text('Unknown')),
    );
  }

  Future<String?> _showProfileMenu() {
    final chip = _accountKey.currentContext?.findRenderObject() as RenderBox?;
    final origin = chip?.localToGlobal(.zero);
    final current = curProfile;

    return showMenu<String>(
      context: context,
      position: chip == null || origin == null
          ? .fill
          : .fromLTRB(
              origin.dx,
              origin.dy + chip.size.height + 2,
              origin.dx + chip.size.width,
              0,
            ),
      // Ideally: top corners at 8, bottom at 16, with shape morphing on the
      // chip.
      shape: const RoundedRectangleBorder(borderRadius: .all(.circular(16))),
      constraints: .tightFor(width: chip?.size.width),
      menuPadding: .zero,
      color: context.c.surfaceContainerLow,
      clipBehavior: .antiAlias,
      items: [
        for (final profile in profiles!)
          if (profile != current)
            PopupMenuItem(
              value: profile.visualId,
              padding: const .only(left: 12, right: 16),
              child: _ProfileMenuEntry(profile),
            ),
      ],
    );
  }

  Future<void> _pickProfile() async {
    final picked = await _showProfileMenu();
    if (picked == null || !mounted) return;

    final success = await context.ar.runTask(
      context: context,
      callback: (session) {
        final resource = session.user.allResources.firstWhereOrNull(
          (resource) => resource.visualId == picked,
        );
        if (resource == null) return false;

        session.changeUserResource(resource);
        return true;
      },
      debugLabel: 'Update the currently selected resource',
    );

    if (success) {
      logger.info('Successfully picked account $picked');
    } else {
      logger.warning('Failed to pick account $picked');
    }

    if (mounted) await reload();
    if (mounted) widget.reloadPage();
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) => _buildContent(context);

  @override
  Widget buildLoading(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    double? progress,
  ) => _buildContent(context);

  @override
  Set<String> get loadChannels => {};

  @override
  Future<void> load(RemoteSession session) async {
    final resources = session.user.requestableResources;
    final selected =
        resources.firstWhereOrNull(
          (resource) => session.stack.clientSignature?.member.id == resource.id,
        ) ??
        resources.firstOrNull;

    profiles = [
      for (final resource in resources)
        .new(
          name: resource.name,
          picture: resource.profilePicture,
          visualId: resource.visualId,
          clazz: resource.studentClass?.name,
        ),
    ];
    curProfileId = selected?.visualId;
  }
}

class _ProfileAvatar extends StatelessWidget {
  const new(this.picture);

  final Uint8List? picture;

  @override
  Widget build(BuildContext context) {
    final bytes = picture;

    return SizedBox.square(
      dimension: 18,
      child: CircleAvatar(
        foregroundImage: bytes == null ? null : MemoryImage(bytes),
        backgroundColor: context.c.surface,
      ),
    );
  }
}

class _ProfileMenuEntry extends StatelessWidget {
  const new(this.profile);

  final AvailableProfile profile;

  @override
  Widget build(BuildContext context) {
    final clazz = profile.clazz;

    return Row(
      spacing: 8,
      children: [
        if (context.s.appearance.showProfilePicture)
          _ProfileAvatar(profile.picture),

        Flexible(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              Text(profile.name),
              if (clazz != null)
                Text(
                  clazz,
                  style: context.tt.bodySmall?.copyWith(
                    color: context.c.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class HomePageChip extends StatelessWidget {
  const new({
    super.key,
    this.leading,
    required this.label,
    this.trailing,
    this.onTap,
  });

  final Widget? leading;
  final Widget label;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final background = enabled
        ? context.c.tertiaryContainer
        : context.c.surface;
    final foreground = enabled
        ? context.c.onTertiaryContainer
        : context.c.onSurface;

    return Container(
      height: 48,
      padding: const .all(4),
      decoration: BoxDecoration(
        color: context.c.surfaceContainerLow,
        borderRadius: .circular(16),
      ),
      child: Pressable(
        onPressed: onTap,
        borderRadius: .circular(12),
        child: Ink(
          padding: const .symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: background,
            borderRadius: .circular(12),
          ),
          child: DefaultTextStyle(
            style: (context.tt.labelLarge ?? DefaultTextStyle.of(context).style)
                .copyWith(color: foreground),
            child: IconTheme(
              data: .new(color: context.c.onTertiaryContainer, size: 18),
              child: Row(
                children: [
                  ?leading,
                  Padding(
                    padding: const .symmetric(horizontal: 8),
                    child: label,
                  ),
                  ?trailing,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
