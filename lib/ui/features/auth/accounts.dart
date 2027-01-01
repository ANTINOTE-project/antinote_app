import 'dart:async';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/protos/account.pb.dart';
import 'package:antinote_app/data/src/session/wrapper.dart';
import 'package:antinote_app/ui/features/auth/account_type.dart';
import 'package:antinote_app/ui/features/settings/sync_screen.dart';
import 'package:antinote_app/ui/features/shell/tab.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/button.dart';
import 'package:antinote_app/ui/widgets/field.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:flutter/foundation.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key, this.forceLoginScreen = false});

  final bool forceLoginScreen;

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen>
    with WidgetsBindingObserver, PageMixin<AccountsScreen> {
  late List<AntinoteAccount> _accounts;

  String? _defaultUid;
  String? _loggingUid;

  @override
  Future<void> loadPage() async {
    final ar = context.ar;

    _defaultUid = (await ar.storage.getDefaultAccount())?.uid;

    _accounts = await ar.storage.listAccounts();
    _accounts.sort((a, b) {
      if (a.uid == _defaultUid) return -1;
      if (b.uid == _defaultUid) return 1;
      return 0;
    });

    if (_accounts.isEmpty || widget.forceLoginScreen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _pushAccountTypeScreen(context);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _onAccountPressed(AntinoteAccount account) async {
    if (_loggingUid != null) return;

    final ar = context.ar;

    if (ar.accountPicked) {
      if (ar.curAccountUid == account.uid) {
        Navigator.pop(context);
        return;
      }

      ar.unpickAccount();
    }

    setState(() {
      _loggingUid = account.uid;
    });

    final result = await ar.loadAccount(account.uid);

    if (!result) {
      logger.warning('Failed to pick account...');

      if (mounted) {
        setState(() {
          _loggingUid = null;
        });
      }

      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (mounted) {
        Navigator.pop(context);
      }
    });
  }

  Future<void> _openAccountModal(
    BuildContext context,
    AntinoteAccount account,
  ) async {
    await showModalBottomSheet(
      backgroundColor: context.c.surfaceContainerLowest,
      isScrollControlled: true,
      showDragHandle: true,
      context: context,

      builder: (context) {
        return _AccountModal(
          account: account,
          defaultUid: _defaultUid,
          reload: reload,
        );
      },
    );
  }

  Future<void> _pushAccountTypeScreen(BuildContext context) async {
    final result = await Navigator.push<RegisterableAccount>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return AccountTypeLoginScreen(newHome: widget.forceLoginScreen);
        },
      ),
    );

    if (!context.mounted || result == null) return;
    await context.ar.registerAccount(result);

    if (mounted) await reload();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: context.ar.accountPicked,
      child: super.build(context),
    );
  }

  @override
  Widget buildErrored(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    Object? error,
    StackTrace? stackTrace,
  ) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: context.ar.accountPicked),
      body: super.buildErrored(
        context,
        buildLoadingIndicator,
        error,
        stackTrace,
      ),
    );
  }

  @override
  Widget buildLoaded(
    BuildContext context,
    LoadingIndicatorBuilder buildLoadingIndicator,
    bool partial,
  ) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: context.ar.accountPicked,
        notificationPredicate: appBarNotificationPredicate,

        centerTitle: true,
        title: Text(context.l10n.chooseAnAccount),
        titleTextStyle: context.tt.titleLargeEmphasized,
      ),

      floatingActionButtonLocation: .centerFloat,
      floatingActionButtonAnimator: .noAnimation,
      floatingActionButton: Padding(
        padding: const .symmetric(horizontal: 12),

        child: ButtonWidget(
          onPressed: () => _pushAccountTypeScreen(context),
          icon: HugeIconsSolid.add02,
          label: context.l10n.addAnAccount,
        ),
      ),

      body: buildLoadingIndicator(
        slivers: [
          SliverPadding(
            padding: const .only(left: 12, right: 12, bottom: 70),
            sliver: SliverMainAxisGroup(
              slivers: [
                ListWidget(
                  items: _accounts,
                  gap: 4,

                  itemBuilder: (context, account, _) {
                    return TileWidget(
                      onPressed: () => _onAccountPressed(account),
                      borderRadius: const .all(ListWidget.radius),

                      padding: const .only(
                        left: 16,
                        right: 6,
                        top: 8,
                        bottom: 8,
                      ),

                      trailing: _loggingUid == account.uid
                          ? const SizedBox.square(
                              dimension: 48,
                              child: LoadingWidget(size: 32),
                            )
                          : Skeleton.ignore(
                              child: IconButton(
                                onPressed: () {
                                  _openAccountModal(context, account);
                                },
                                tooltip: context.l10n.openAccountSettings,
                                icon: Icon(
                                  HugeIconsSolid.settings01,
                                  color: context.c.outline,
                                  size: 21,
                                ),
                              ),
                            ),

                      title: Row(
                        spacing: 6,

                        children: [
                          Flexible(
                            child: Text(
                              account.name,
                              maxLines: 1,
                              overflow: .ellipsis,
                              style: context.tt.titleMedium?.copyWith(
                                fontWeight: .w800,
                                height: 1.25,
                              ),
                            ),
                          ),

                          if (account.invalid)
                            _Badge(HugeIconsSolid.cancel02, context.c.error),

                          if (_defaultUid == account.uid)
                            _Badge(HugeIconsSolid.star, context.c.secondary),

                          if (account.storeSecurely)
                            _Badge(
                              HugeIconsSolid.biometricAccess,
                              context.c.primary,
                            ),

                          if (account.isDemo)
                            _Badge(
                              HugeIconsSolid.testTube02,
                              context.c.tertiary,
                            ),
                        ],
                      ),

                      subtitle: Text(
                        [
                          account.establishmentName.trim(),
                          account.workspaceName.trim(),
                        ].where((part) => part.isNotEmpty).join(', '),
                        maxLines: 1,
                        overflow: .ellipsis,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.icon, this.color);

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        borderRadius: .circular(90),
      ),
      child: Icon(icon, size: 14, color: color),
    );
  }
}

class _AccountModal extends StatefulWidget {
  final AntinoteAccount account;
  final String? defaultUid;
  final Future<void> Function() reload;

  const _AccountModal({
    required this.account,
    required this.defaultUid,
    required this.reload,
  });

  @override
  State<_AccountModal> createState() => _AccountModalState();
}

class _AccountModalState extends State<_AccountModal> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.account.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: .only(
          bottom: 16 + MediaQuery.viewInsetsOf(context).bottom,
          right: 12,
          left: 12,
        ),

        child: Column(
          mainAxisSize: .min,
          spacing: 12,

          children: [
            Row(
              spacing: 8,

              children: [
                Expanded(
                  child: FieldWidget(
                    controller: _nameController,
                    hintText: context.l10n.renameAccount,
                    leading: const Icon(HugeIconsSolid.userEdit01),
                  ),
                ),

                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _nameController,
                  builder: (context, value, child) {
                    final name = value.text.trim();
                    final canSave =
                        name.isNotEmpty && name != widget.account.name;

                    return IconButton.filledTonal(
                      icon: const Icon(HugeIconsSolid.tick03),
                      iconSize: 22,
                      style: IconButton.styleFrom(
                        fixedSize: const Size.square(51),
                        visualDensity: .standard,
                        shape: RoundedRectangleBorder(
                          borderRadius: .circular(17),
                        ),
                      ),

                      onPressed: canSave
                          ? () async {
                              await context.ar.storage.updateAccount(
                                widget.account.rebuild((acc) {
                                  acc.name = name;
                                }),
                                widget.account.uid,
                              );

                              await widget.reload();

                              if (context.mounted) Navigator.pop(context);
                            }
                          : null,
                    );
                  },
                ),
              ],
            ),

            ListWidget.list(
              items: [
                .new(
                  title: Text(context.l10n.autoLogin),
                  subtitle: Text(context.l10n.autoLoginSubtitle),
                  switchValue: widget.defaultUid == widget.account.uid,
                  onSwitchChanged: (value) async {
                    await context.ar.storage.setDefault(
                      value ? widget.account.uid : null,
                    );
                    await widget.reload();

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                ),

                .new(
                  title: Text(context.l10n.secureStore),
                  subtitle: Text(context.l10n.secureStoreSubtitle),
                  switchValue: widget.account.storeSecurely,
                  onSwitchChanged: (value) async {
                    if (value == widget.account.storeSecurely) {
                      return;
                    }

                    await context.ar.storage.updateAccount(
                      widget.account.rebuild((acc) {
                        acc.storeSecurely = value;
                      }),
                      widget.account.uid,
                    );

                    await widget.reload();

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                ),

                if (kDebugMode)
                  .new(
                    title: Text(context.l10n.accountSyncSettings),
                    trailing: const Icon(HugeIconsSolid.arrowRight01),
                    onPressed: widget.account.storeSecurely
                        ? null
                        : () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SettingsSyncScreen(
                                  accountUid: widget.account.uid,
                                ),
                              ),
                            );
                          },
                  ),
              ],
              isColumn: true,
              isSliver: false,
            ),

            ButtonWidget(
              onPressed: () async {
                await context.ar.storage.deleteAccount(widget.account.uid);
                await widget.reload();
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              variant: .dangerous,
              icon: HugeIconsSolid.delete02,
              label: context.l10n.deleteAccount,
            ),
          ],
        ),
      ),
    );
  }
}
