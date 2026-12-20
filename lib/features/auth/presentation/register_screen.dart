import 'package:flutter/material.dart';
import 'package:paint_track/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/utils/form_validators.dart';
import '../../../core/widgets/big_button.dart';
import 'auth_state_provider.dart';

/// Screen 03 — Registration / Owner Account Setup.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _ownerController = TextEditingController();
  final _businessController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _ownerController.dispose();
    _businessController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isLoading) return;
    setState(() => _isLoading = true);
    final lang = Localizations.localeOf(context).languageCode;
    final error = await ref.read(authStateProvider.notifier).signUp(
          email: _emailController.text,
          password: _passwordController.text,
          ownerName: _ownerController.text,
          businessName: _businessController.text,
          languageCode: lang,
        );
    if (!mounted) return;
    setState(() => _isLoading = false);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.registerTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _ownerController,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.ownerNameLabel),
                  ),
                  validator: (v) => FormValidators.requiredText(
                    v,
                    errRequired: l10n.errRequired,
                    minLength: 2,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _businessController,
                  decoration: InputDecoration(
                    labelText:
                        FormValidators.requiredLabel(l10n.businessNameLabel),
                  ),
                  validator: (v) => FormValidators.requiredText(
                    v,
                    errRequired: l10n.errRequired,
                    minLength: 2,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.emailLabel),
                  ),
                  validator: (v) => FormValidators.email(
                    v,
                    errRequired: l10n.errRequired,
                    errInvalidEmail: l10n.errInvalidEmail,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: FormValidators.requiredLabel(l10n.passwordLabel),
                  ),
                  validator: (v) => FormValidators.password(
                    v,
                    errRequired: l10n.errRequired,
                    errShort: l10n.errPasswordShort,
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _confirmController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText:
                        FormValidators.requiredLabel(l10n.confirmPasswordLabel),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return l10n.errRequired;
                    if (v != _passwordController.text) {
                      return l10n.errPasswordMismatch;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),
                BigButton(
                  label: l10n.createAccount,
                  icon: Icons.check_circle_outline_rounded,
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(l10n.alreadyHaveAccount),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
