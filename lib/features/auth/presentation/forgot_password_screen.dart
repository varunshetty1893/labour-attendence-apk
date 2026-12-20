import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/widgets/big_button.dart';
import 'auth_state_provider.dart';

/// Screen 04 — Forgot Password.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isLoading) return;
    setState(() => _isLoading = true);
    final error = await ref
        .read(authStateProvider.notifier)
        .sendPasswordReset(_emailController.text);
    if (!mounted) return;
    setState(() => _isLoading = false);
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error ?? l10n.sendResetLink)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.forgotPasswordTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.emailLabel),
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                  validator: (v) => FormValidators.email(
                    v,
                    errRequired: l10n.errRequired,
                    errInvalidEmail: l10n.errInvalidEmail,
                  ),
                ),
                const SizedBox(height: 20),
                BigButton(
                  label: l10n.sendResetLink,
                  icon: Icons.send_rounded,
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
