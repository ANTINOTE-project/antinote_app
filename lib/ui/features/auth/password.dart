import 'package:antinote_api/antinote_api.dart';
import 'package:antinote_app/data/src/session/wrapper.dart';
import 'package:antinote_app/ui/utils/utils.dart';
import 'package:antinote_app/ui/widgets/animated_icon.dart';
import 'package:antinote_app/ui/widgets/button.dart';
import 'package:antinote_app/ui/widgets/field.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons_pro/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class PasswordLoginScreen extends StatefulWidget {
  final Workspace workspace;
  final Uri baseUrl;

  const PasswordLoginScreen({
    super.key,
    required this.workspace,
    required this.baseUrl,
  });

  @override
  State<PasswordLoginScreen> createState() => _PasswordLoginScreenState();
}

class _PasswordLoginScreenState extends State<PasswordLoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _showPassword = false;
  bool loginJustFailed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.loginToAccount),
        titleTextStyle: context.tt.titleLargeEmphasized,

        bottom: PreferredSize(
          preferredSize: const .fromHeight(16),
          child: Text(context.l10n.loginPasswordSubtitle),
        ),
      ),

      floatingActionButtonAnimator: .noAnimation,
      floatingActionButtonLocation: .centerFloat,
      floatingActionButton: Padding(
        padding: const .symmetric(horizontal: 12),

        child: ButtonWidget(
          onPressed: () async {
            final credentials = PasswordCredentials(
              username: _usernameController.text.trim(),
              password: _passwordController.text.trim(),

              workspace: widget.workspace,
              baseUrl: widget.baseUrl,
              cookies: [],

              deviceUuid: Credentials.generateDeviceUuid(),
            );

            try {
              final result = await credentials.login(
                options: context.s.networking.sessionOptions,
              );

              if (context.mounted) {
                TextInput.finishAutofillContext();

                Navigator.pop(
                  context,
                  SessionWrapper.register(result, credentials),
                );
              }
            } catch (e, st) {
              logger.severe('Could not login using password', e, st);
              loginJustFailed = true;
            }
          },

          label: context.l10n.loginButton,
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const .symmetric(horizontal: 12),

          child: AutofillGroup(
            child: Column(
              spacing: 6,

              children: [
                FieldWidget(
                  controller: _usernameController,

                  leading: const Icon(HugeIconsSolid.user),
                  hintText: context.l10n.loginUsername,

                  keyboardType: .name,
                  autofillHints: const [AutofillHints.username],
                  autoCorrect: false,
                  inputAction: .next,
                ),

                FieldWidget(
                  controller: _passwordController,

                  leading: const Icon(HugeIconsSolid.lockPassword),

                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },

                    icon: AnimatedIconWidget(
                      iconOn: HugeIconsSolid.view,
                      iconOff: HugeIconsSolid.viewOffSlash,
                      value: _showPassword,
                    ),
                  ),

                  hintText: context.l10n.loginPassword,

                  keyboardType: .visiblePassword,
                  autofillHints: const [AutofillHints.password],
                  autoCorrect: false,
                  inputAction: .done,
                  obscureText: !_showPassword,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
