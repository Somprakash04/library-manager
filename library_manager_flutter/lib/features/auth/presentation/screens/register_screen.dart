import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:library_manager_client/library_manager_client.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/feedback_banner.dart';
import '../providers/auth_provider.dart';

/// Manager & Library branch onboarding screen wired to `AuthEndpoint.register`.
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _libraryNameController = TextEditingController();
  final _librarySlugController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _pincodeController = TextEditingController();

  bool _slugEditedManually = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _libraryNameController.dispose();
    _librarySlugController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _onLibraryNameChanged(String value) {
    if (_slugEditedManually) return;
    _librarySlugController.text = FormValidators.suggestSlug(value);
  }

  Future<void> _submit() async {
    ref.read(authNotifierProvider.notifier).clearError();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final request = RegisterRequest(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim().toLowerCase(),
      password: _passwordController.text,
      phone: _phoneController.text.replaceAll(RegExp(r'[\s+\-()]'), ''),
      libraryName: _libraryNameController.text.trim(),
      librarySlug: _librarySlugController.text.trim().toLowerCase(),
      address: _addressController.text.trim(),
      city: _cityController.text.trim(),
      state: _stateController.text.trim(),
      pincode: _pincodeController.text.trim(),
    );

    await ref.read(authNotifierProvider.notifier).register(request);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isSubmitting = authState.isSubmitting;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Library Account'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: isSubmitting ? null : () => context.go('/login'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Register Your Library Branch',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Sets up your manager credentials and primary study hall branch in one step.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (authState.errorMessage != null) ...[
                          FeedbackBanner(
                            message: authState.errorMessage!,
                            type: FeedbackType.error,
                            onDismiss: () => ref
                                .read(authNotifierProvider.notifier)
                                .clearError(),
                          ),
                          const SizedBox(height: 20),
                        ],
                        _SectionHeader(
                          icon: Icons.person_outline_rounded,
                          title: 'Manager Details',
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _fullNameController,
                          label: 'Full Name',
                          hint: 'Aarav Sharma',
                          prefixIcon: Icons.badge_outlined,
                          textInputAction: TextInputAction.next,
                          validator: (v) =>
                              FormValidators.requiredField(v, 'Full name'),
                          enabled: !isSubmitting,
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final twoCols = constraints.maxWidth >= 520;
                            final emailField = AppTextField(
                              controller: _emailController,
                              label: 'Email Address',
                              hint: 'manager@library.com',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: FormValidators.email,
                              enabled: !isSubmitting,
                            );
                            final phoneField = AppTextField(
                              controller: _phoneController,
                              label: 'Phone Number',
                              hint: '9876543210',
                              prefixIcon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              validator: FormValidators.phone,
                              enabled: !isSubmitting,
                            );
                            if (twoCols) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: emailField),
                                  const SizedBox(width: 14),
                                  Expanded(child: phoneField),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                emailField,
                                const SizedBox(height: 14),
                                phoneField,
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final twoCols = constraints.maxWidth >= 520;
                            final pwField = AppTextField(
                              controller: _passwordController,
                              label: 'Password',
                              prefixIcon: Icons.lock_outline_rounded,
                              isPassword: true,
                              textInputAction: TextInputAction.next,
                              validator: FormValidators.password,
                              enabled: !isSubmitting,
                            );
                            final confirmField = AppTextField(
                              controller: _confirmPasswordController,
                              label: 'Confirm Password',
                              prefixIcon: Icons.lock_reset_rounded,
                              isPassword: true,
                              textInputAction: TextInputAction.next,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return 'Please confirm your password.';
                                }
                                if (v != _passwordController.text) {
                                  return 'Passwords do not match.';
                                }
                                return null;
                              },
                              enabled: !isSubmitting,
                            );
                            if (twoCols) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: pwField),
                                  const SizedBox(width: 14),
                                  Expanded(child: confirmField),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                pwField,
                                const SizedBox(height: 14),
                                confirmField,
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 26),
                        _SectionHeader(
                          icon: Icons.storefront_outlined,
                          title: 'Library Branch Details',
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _libraryNameController,
                          label: 'Library / Study Room Name',
                          hint: 'Central City Study Library',
                          prefixIcon: Icons.local_library_outlined,
                          textInputAction: TextInputAction.next,
                          onChanged: _onLibraryNameChanged,
                          validator: (v) =>
                              FormValidators.requiredField(v, 'Library name'),
                          enabled: !isSubmitting,
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _librarySlugController,
                          label: 'Unique Library Slug',
                          hint: 'central-city-study-library',
                          prefixIcon: Icons.link_rounded,
                          textInputAction: TextInputAction.next,
                          onChanged: (_) => _slugEditedManually = true,
                          validator: FormValidators.librarySlug,
                          enabled: !isSubmitting,
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _addressController,
                          label: 'Street Address',
                          hint: '42 MG Road, 2nd Floor',
                          prefixIcon: Icons.location_on_outlined,
                          textInputAction: TextInputAction.next,
                          validator: (v) =>
                              FormValidators.requiredField(v, 'Address'),
                          enabled: !isSubmitting,
                        ),
                        const SizedBox(height: 14),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final threeCols = constraints.maxWidth >= 520;
                            final cityField = AppTextField(
                              controller: _cityController,
                              label: 'City',
                              textInputAction: TextInputAction.next,
                              validator: (v) =>
                                  FormValidators.requiredField(v, 'City'),
                              enabled: !isSubmitting,
                            );
                            final stateField = AppTextField(
                              controller: _stateController,
                              label: 'State',
                              textInputAction: TextInputAction.next,
                              validator: (v) =>
                                  FormValidators.requiredField(v, 'State'),
                              enabled: !isSubmitting,
                            );
                            final pincodeField = AppTextField(
                              controller: _pincodeController,
                              label: 'Pincode',
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              validator: FormValidators.pincode,
                              onFieldSubmitted: (_) => _submit(),
                              enabled: !isSubmitting,
                            );
                            if (threeCols) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: cityField),
                                  const SizedBox(width: 12),
                                  Expanded(child: stateField),
                                  const SizedBox(width: 12),
                                  Expanded(child: pincodeField),
                                ],
                              );
                            }
                            return Column(
                              children: [
                                cityField,
                                const SizedBox(height: 14),
                                stateField,
                                const SizedBox(height: 14),
                                pincodeField,
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        AppPrimaryButton(
                          label: 'Create Library & Sign In',
                          icon: Icons.check_circle_outline_rounded,
                          isLoading: isSubmitting,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              'Already registered?',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            TextButton(
                              onPressed: isSubmitting
                                  ? null
                                  : () => context.go('/login'),
                              child: const Text('Sign In'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;

  const _SectionHeader({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
        ),
      ],
    );
  }
}
