import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_events.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_header.dart';
import '../widgets/fingerprint_icon_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({required this.phone, super.key});

  final String phone;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const int _pinLength = 5;

  late final TextEditingController _phoneController;
  final _pinController = TextEditingController();
  bool _isBangla = false;
  bool _isPinComplete = false;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController(text: '+88  ${widget.phone}');
  }

  @override
  void didUpdateWidget(covariant LoginPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.phone != widget.phone) {
      _phoneController.text = '+88  ${widget.phone}';
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _onPinChanged(String value) {
    final complete = value.length == _pinLength;
    if (complete != _isPinComplete) {
      setState(() => _isPinComplete = complete);
    }
  }

  void _showPinHelp() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Forgot PIN?'),
        content: const Text(
          'PIN reset is not available in this local demo yet.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showDemoMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _submitPin() {
    if (!_isPinComplete) {
      _showDemoMessage('Please enter your 5-digit bKash PIN.');
      return;
    }
    context.read<AuthBloc>().add(LoginRequested(pin: _pinController.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoginSuccess) {
          context.go('/home');
        } else if (state case AuthLoginFailure(:final message)) {
          _showDemoMessage(message);
        }
      },
      child: Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AuthHeader(
                      languageLabel: _isBangla ? 'English' : 'বাংলা',
                      onLanguageToggle: () {
                        setState(() => _isBangla = !_isBangla);
                      },
                      onQrPressed: () => _showDemoMessage(
                        'QR login is not available in this local demo yet.',
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Log In',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.25,
                      ),
                    ),
                    Text(
                      'to your bKash account',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 32),
                    AppTextField(
                      controller: _phoneController,
                      label: 'Account Number',
                      keyboardType: TextInputType.number,
                      readOnly: true,
                      labelStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      controller: _pinController,
                      label: 'bKash PIN',
                      hint: 'Enter bKash PIN',
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      obscureText: true,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(_pinLength),
                      ],
                      onChanged: _onPinChanged,
                      labelStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                      hintStyle: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textHint,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        letterSpacing: 2,
                      ),
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 38,
                        minHeight: 38,
                      ),
                      suffixIcon: FingerprintIconButton(
                        size: 36,
                        onTap: () => _showDemoMessage(
                          'Biometric login is not configured in this demo.',
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: _showPinHelp,
                      borderRadius: BorderRadius.circular(4),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Forgot PIN? Try PIN Reset',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _LoginNextBar(
              enabled: _isPinComplete,
              onPressed: _submitPin,
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _LoginNextBar extends StatelessWidget {
  const _LoginNextBar({
    required this.enabled,
    required this.onPressed,
  });

  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: enabled ? AppColors.primary : const Color(0xFF8E8E93),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      child: InkWell(
        onTap: onPressed,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        child: Container(
          width: double.infinity,
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Next',
                style: TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(
                Icons.arrow_forward,
                color: AppColors.textOnPrimary,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
