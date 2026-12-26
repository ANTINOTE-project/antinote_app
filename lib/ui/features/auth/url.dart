import 'dart:async';

import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/bottom_padding.dart';
import 'package:antinote_app/ui/widgets/button.dart';
import 'package:antinote_app/ui/widgets/field.dart';
import 'package:antinote_app/ui/widgets/list.dart';
import 'package:antinote_app/ui/widgets/loading.dart';
import 'package:flutter/foundation.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

import 'account_type.dart';
import 'cas_modal.dart';

class UrlLoginScreen extends StatefulWidget {
  final AccountType accountType;

  const UrlLoginScreen({super.key, required this.accountType});

  @override
  State<UrlLoginScreen> createState() => _UrlLoginScreenState();
}

class _UrlLoginScreenState extends State<UrlLoginScreen> {
  final _controller = TextEditingController(
    text: kDebugMode ? 'https://demo.index-education.net/pronote' : null,
  );
  Timer? _debounce;

  Completer<SpecificInstanceParameters?>? lastApplicableParameters;
  Uri? instanceUrl;

  @override
  void didChangeDependencies() {
    _onQueryChanged();
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();

    super.dispose();
  }

  void _onQueryChanged() {
    _debounce?.cancel();

    setState(() {
      lastApplicableParameters = Completer();
    });

    _debounce = Timer(const Duration(seconds: 3), () async {
      instanceUrl = Uri.tryParse(_controller.text.trim());

      if (instanceUrl == null) {
        return lastApplicableParameters?.complete(null);
      }

      try {
        final workspacesSession = await RemoteSession.init(
          instanceUrl!,
          workspace: Workspace.common,
          parameters: {
            ...RemoteSession.baseParameters,
            ...RemoteSession.delegationBypassParameters,
          },
        );

        await workspacesSession.access(const InstanceParametersAccessor());
        await workspacesSession.access(const DisconnectionAccessor.unlogged());

        for (final workspace in workspacesSession.broadInstance.workspaces) {
          try {
            final session = await RemoteSession.init(
              instanceUrl!,
              workspace: workspace,
              parameters: {
                ...RemoteSession.baseParameters,
                ...RemoteSession.delegationBypassParameters,
              },
            );

            await session.access(const InstanceParametersAccessor());
            await session.access(const DisconnectionAccessor.unlogged());

            lastApplicableParameters?.complete(session.instance);
            break;
          } catch (e, st) {
            if (kDebugMode) {
              logger.severe(
                'Could not start ${workspace.label} session at $instanceUrl',
                e,
                st,
              );
            }
          }
        }
      } catch (e) {
        return lastApplicableParameters?.complete(null);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.loginUrl),
        titleTextStyle: context.tt.titleLargeEmphasized,

        bottom: PreferredSize(
          preferredSize: const .fromHeight(16),
          child: Text(context.l10n.loginUrlSubtitle),
        ),
      ),

      body: Padding(
        padding: const .symmetric(horizontal: 12),

        child: Column(
          crossAxisAlignment: .start,

          children: [
            Padding(
              padding: const .only(bottom: 12),

              // TODO: Make it so it doesn't overflow
              child: FieldWidget(
                controller: _controller,
                hintText: context.l10n.loginUrlHint,
                leading: const Icon(HugeIconsSolid.link04),
                onChanged: (_) => _onQueryChanged(),
              ),
            ),

            Expanded(
              child: CustomScrollView(
                physics: const ClampingScrollPhysics(),

                slivers: [
                  FutureBuilder(
                    future: lastApplicableParameters?.future,

                    builder: (context, snapshot) {
                      if (snapshot.connectionState == .none) {
                        return const SliverToBoxAdapter(
                          child: SizedBox.shrink(),
                        );
                      }

                      if (snapshot.connectionState != .done) {
                        return const SliverFillRemaining(
                          child: LoadingWidget(),
                        );
                      }

                      if (!snapshot.hasData) {
                        return SliverFillRemaining(
                          child: Center(child: Text(context.l10n.couldNotLoad)),
                        );
                      }

                      final instance = snapshot.requireData!;

                      return SliverToBoxAdapter(
                        child: Column(
                          spacing: 8,

                          children: [
                            ListWidget.list(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              isSliver: false,

                              items: [
                                .new(
                                  title: Text(context.l10n.instanceName),
                                  subtitle: Text(
                                    context.l10n.instanceNameValue(
                                      instance.establishmentName,
                                      instance.loginEstablishmentName,
                                    ),
                                  ),
                                ),
                                .new(
                                  title: Text(context.l10n.remoteVersion),
                                  subtitle: Text(instance.version.toString()),
                                ),
                                .new(
                                  title: Text(context.l10n.remoteYear),
                                  subtitle: Text(
                                    context.l10n.remoteYearSubtitle(
                                      instance.firstDate,
                                      instance.lastDate,
                                    ),
                                  ),
                                ),
                                .new(
                                  title: Text(context.l10n.remotePeriods),
                                  subtitle: Text(
                                    instance.periods
                                        .map(
                                          (e) =>
                                              '- ${e.name} (${e.startDate} → ${e.endDate})',
                                        )
                                        .join('\n'),
                                  ),
                                ),
                              ],
                            ),

                            ButtonWidget(
                              onPressed: () async {
                                try {
                                  final parameters =
                                      await MobileInstanceParameters.fetch(
                                        instanceUrl!,
                                      );

                                  if (!context.mounted) return;

                                  final result = await showCasModal(
                                    context,
                                    parameters: parameters!,
                                    accountType: widget.accountType,
                                  );

                                  if (result != null && context.mounted) {
                                    Navigator.pop(context, result);
                                  }
                                } catch (e, st) {
                                  logger.severe(
                                    'Error during fetch of parameters',
                                    e,
                                    st,
                                  );
                                }
                              },

                              label: context.l10n.loginButton,
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const BottomPadding(padding: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
