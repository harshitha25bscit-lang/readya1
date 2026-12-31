import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../utils/validators.dart';
import '../widgets/feedback_helpers.dart';
import 'app_shell.dart';

enum _AuthMode { login, register, recover }

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  _AuthMode _mode = _AuthMode.login;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final auth = AuthService.instance;
    late final AuthResult result;

    switch (_mode) {
      case _AuthMode.login:
        result = auth.login(
          email: _emailController.text,
          password: _passwordController.text,
        );
      case _AuthMode.register:
        result = auth.register(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
      case _AuthMode.recover:
        result = auth.resetPassword(
          email: _emailController.text,
          newPassword: _passwordController.text,
        );
    }

    if (!mounted) return;
    if (result.success) {
      AppFeedback.showSuccess(context, result.message);
      if (_mode == _AuthMode.recover) {
        setState(() => _mode = _AuthMode.login);
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const AppShell()),
        );
      }
    } else {
      AppFeedback.showError(context, result.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (_mode) {
      _AuthMode.login => 'Sign In to READYA',
      _AuthMode.register => 'Create Your Account',
      _AuthMode.recover => 'Reset Password',
    };

    final buttonLabel = switch (_mode) {
      _AuthMode.login => 'Sign In',
      _AuthMode.register => 'Register',
      _AuthMode.recover => 'Update Password',
    };

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 2,
              color: AppColors.crispWhite,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.lg),
                side: const BorderSide(color: AppColors.softBorder),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(
                        Icons.bolt_rounded,
                        color: AppColors.accentOrange,
                        size: 44,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryBlue,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (_mode == _AuthMode.register) ...[
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Full Name',
                            prefixIcon: Icon(Icons.person_outline),
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              Validators.requiredField(v, label: 'Full name'),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: Validators.email,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: _mode == _AuthMode.recover
                              ? 'New Password'
                              : 'Password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                        validator: Validators.password,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: AppColors.crispWhite,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: _submit,
                        child: Text(buttonLabel),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (_mode == _AuthMode.login) ...[
                        TextButton(
                          onPressed: () =>
                              setState(() => _mode = _AuthMode.recover),
                          child: const Text('Forgot Password?'),
                        ),
                        TextButton(
                          onPressed: () =>
                              setState(() => _mode = _AuthMode.register),
                          child: const Text("Don't have an account? Register"),
                        ),
                      ] else
                        TextButton(
                          onPressed: () =>
                              setState(() => _mode = _AuthMode.login),
                          child: const Text('Back to Sign In'),
                        ),
                      const Divider(height: AppSpacing.md),
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) => const AppShell(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.shield_outlined,
                          color: AppColors.accentOrange,
                        ),
                        label: const Text(
                          'Continue as Guest',
                          style: TextStyle(color: AppColors.accentOrange),
                        ),
                      ),
                    ],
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
