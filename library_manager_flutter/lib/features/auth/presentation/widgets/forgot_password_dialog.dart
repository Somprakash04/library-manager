import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_failure.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/feedback_banner.dart';
import '../providers/auth_provider.dart';

/// Dialog allowing a manager to request a password reset code and optionally
/// complete the reset using the received request ID and verification code.
class ForgotPasswordDialog extends ConsumerStatefulWidget {
  final String? initialEmail;

  const ForgotPasswordDialog({super.key, this.initialEmail});

  @override
  ConsumerState<ForgotPasswordDialog> createState() =>
      _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends ConsumerState<ForgotPasswordDialog> {
  final _requestFormKey = GlobalKey<FormState>();
  final _resetFormKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  final _requestIdController = TextEditingController();
  final _codeController = TextEditingController();
  final _newPasswordController = TextEditingController();

  bool _isResetStep = false;
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    _emailController.dispose();
    _requestIdController.dispose();
    _codeController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  Future<void> _sendResetRequest() async {
    if (!(_requestFormKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final message = await ref
          .read(authNotifierProvider.notifier)
          .forgotPassword(_emailController.text);
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _successMessage = message;
        _isResetStep = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = AppFailure.fromError(e).message;
      });
    }
  }

  Future<void> _completeReset() async {
    if (!(_resetFormKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final message = await ref
          .read(authNotifierProvider.notifier)
          .resetPassword(
            passwordResetRequestId: _requestIdController.text,
            verificationCode: _codeController.text,
            newPassword: _newPasswordController.text,
          );
      if (!mounted) return;
      Navigator.of(context).pop(message);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = AppFailure.fromError(e).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isResetStep ? 'Enter Reset Code' : 'Reset Password'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_errorMessage != null) ...[
                FeedbackBanner(
                  message: _errorMessage!,
                  type: FeedbackType.error,
                ),
                const SizedBox(height: 12),
              ],
              if (_successMessage != null) ...[
                FeedbackBanner(
                  message: _successMessage!,
                  type: FeedbackType.success,
                ),
                const SizedBox(height: 12),
              ],
              if (!_isResetStep)
                Form(
                  key: _requestFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Enter the registered email address for your manager account to receive a verification code.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      AppTextField(
                        controller: _emailController,
                        label: 'Manager Email',
                        hint: 'manager@library.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: FormValidators.email,
                        enabled: !_isLoading,
                      ),
                    ],
                  ),
                )
              else
                Form(
                  key: _resetFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppTextField(
                        controller: _requestIdController,
                        label: 'Reset Request ID (UUID)',
                        prefixIcon: Icons.vpn_key_outlined,
                        validator: (v) =>
                            FormValidators.requiredField(v, 'Reset Request ID'),
                        enabled: !_isLoading,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _codeController,
                        label: 'Verification Code',
                        prefixIcon: Icons.pin_outlined,
                        validator: (v) => FormValidators.requiredField(
                          v,
                          'Verification code',
                        ),
                        enabled: !_isLoading,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _newPasswordController,
                        label: 'New Password',
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        validator: FormValidators.password,
                        enabled: !_isLoading,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        if (_isResetStep)
          TextButton(
            onPressed: _isLoading
                ? null
                : () => setState(() {
                      _isResetStep = false;
                      _errorMessage = null;
                    }),
            child: const Text('Back'),
          ),
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        SizedBox(
          width: 150,
          child: AppPrimaryButton(
            label: _isResetStep ? 'Reset Password' : 'Send Code',
            isLoading: _isLoading,
            onPressed: _isResetStep ? _completeReset : _sendResetRequest,
          ),
        ),
      ],
    );
  }
}
