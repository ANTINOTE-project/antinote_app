import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/features/auth/accounts.dart';
import 'package:antinote_app/ui/utils/src/context.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:antinote_app/ui/widgets/text_icon.dart';
import 'package:flutter/foundation.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

import 'sync_screen.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  Future<void>? reconnectFuture;

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        TextIcon.sliver(
          icon: HugeIconsSolid.userAccount,
          label: context.l10n.accounts,
        ),

        ListWidget.list(
          items: [
            .new(
              title: Text(context.l10n.chooseAnAccount),
              subtitle: Text(context.l10n.chooseAnAccountSubtitle),
              trailing: Icon(
                HugeIconsSolid.arrowRight01,
                color: context.c.outline,
              ),

              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const AccountsScreen();
                  },
                ),
              ),
            ),

            if (kDebugMode)
              .new(
                title: Text(context.l10n.accountSyncSettings),
                subtitle: Text(context.l10n.accountSyncSettingsSubtitle),

                trailing: Icon(
                  HugeIconsSolid.arrowRight01,
                  color: context.c.outline,
                ),

                onPressed: () async {
                  if (context.ar.curAccountUid == null) {
                    await context.ar.ensureAccountPicked(context: context);
                  }

                  if (!context.mounted) return;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SettingsSyncScreen(
                        accountUid: context.ar.curAccountUid!,
                      ),
                    ),
                  );
                },
              ),

            if (kDebugMode)
              .new(
                title: const Text('Expire session'),
                subtitle: const Text(
                  'Disconnects the Pronote session on the server (debug)',
                ),
                onPressed: () async {
                  final wrapper = context.ar.curSession;

                  try {
                    await context.ar.runTask(
                      context: context,
                      callback: (session) =>
                          session.access(const DisconnectionAccessor.logged()),
                      debugLabel: 'Debug: expire session',
                    );
                  } on SessionException {
                    /* Pronote answers the disconnection with "page expired". */
                  }

                  // We pretend the session is still alive, like when a poll
                  // succeeds right before a task fails.
                  wrapper?.updatePollingState(.alive);

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Session expired')),
                  );
                },
              ),

            .new(
              title: Text(context.l10n.reconnectAccount),
              onPressed: () {
                if (reconnectFuture != null) return;

                setState(() {
                  reconnectFuture = () async {
                    await context.ar.curSession?.ensureSession(
                      storage: context.ar.storage,
                      options: context.s.networking.sessionOptions,
                      force: true,
                    );

                    reconnectFuture = null;
                  }();
                });
              },

              trailing: FutureBuilder(
                future: reconnectFuture,

                builder: (context, snapshot) {
                  if (snapshot.connectionState == .none ||
                      snapshot.connectionState == .done) {
                    return const SizedBox.shrink();
                  }

                  return const LoadingWidget(size: 15);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
