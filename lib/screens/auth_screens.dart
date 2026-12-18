import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'main_shell.dart';

Widget _authHeader(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const OmLogo(size: 54),
      const SizedBox(height: 20),
      Text(title, style: AppText.display()),
      const SizedBox(height: 8),
      Text(subtitle, style: AppText.muted(size: 14.5)),
    ],
  );
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 26, 22, 26),
          children: [
            _authHeader(
              'Sign in to\nShivOnlineService',
              'Your cart and selected delivery pin stay preserved across sign-in.',
            ),
            const SizedBox(height: 30),
            const AppTextField(
              label: 'Email Address',
              hint: 'you@example.com',
              icon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 18),
            const AppTextField(
              label: 'Password',
              hint: 'Enter your password',
              icon: Icons.lock_outline_rounded,
              obscure: true,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ForgotPasswordScreen(),
                  ),
                ),
                child: Text(
                  'Forgot password?',
                  style: AppText.smallBold(size: 13.5),
                ),
              ),
            ),
            const SizedBox(height: 6),
            GlossyButton(
              text: 'Sign In',
              icon: Icons.login_rounded,
              onTap: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const MainShell()),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                const Expanded(child: Divider(color: AppColors.border)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'or continue with',
                    style: AppText.muted(size: 12.5),
                  ),
                ),
                const Expanded(child: Divider(color: AppColors.border)),
              ],
            ),
            const SizedBox(height: 16),
            SecondaryButton(
              text: 'Continue with Google',
              icon: Icons.g_mobiledata_rounded,
              onTap: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const MainShell()),
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'New to ShivOnlineService?  ',
                  style: AppText.body(size: 14),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  ),
                  child: Text(
                    'Create an account',
                    style: AppText.smallBold(size: 14),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Have an unverified account?  ',
                  style: AppText.muted(size: 13.5),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const OtpVerifyScreen(
                        title: 'Resume email verification',
                      ),
                    ),
                  ),
                  child: Text(
                    'Verify email',
                    style: AppText.smallBold(size: 13.5),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _terms = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const CircleBackButton()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 26),
        children: [
          _authHeader(
            'Create your account',
            'Order fresh Gujarati thalis, live farsan & ghee sweets in minutes.',
          ),
          const SizedBox(height: 28),
          const AppTextField(
            label: 'Full Name',
            hint: 'Your name',
            icon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Email Address',
            hint: 'you@example.com',
            icon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Mobile Number',
            hint: '+91 98765 43210',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Password',
            hint: 'Create a strong password',
            icon: Icons.lock_outline_rounded,
            obscure: true,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _terms,
                onChanged: (v) => setState(() => _terms = v ?? false),
                activeColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'I agree to the Terms of Service and Privacy Policy of ShivOnlineService.',
                    style: AppText.muted(size: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GlossyButton(
            text: 'Create Account',
            icon: Icons.person_add_alt_1_rounded,
            onTap: !_terms
                ? null
                : () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const OtpVerifyScreen(
                        title: 'Verify your email',
                        subtitle: 'We sent a 4-digit code to your email.',
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Already have an account?  ', style: AppText.body(size: 14)),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Text('Sign in', style: AppText.smallBold(size: 14)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const CircleBackButton()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 26),
        children: [
          _authHeader(
            'Password Recovery',
            'Enter your registered email to receive an expiring single-use reset code.',
          ),
          const SizedBox(height: 30),
          const AppTextField(
            label: 'Email Address',
            hint: 'you@example.com',
            icon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 24),
          GlossyButton(
            text: 'Send Reset Code',
            icon: Icons.send_rounded,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const OtpVerifyScreen(
                  title: 'Check your email',
                  subtitle: 'Enter the 4-digit reset code we sent you.',
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Text(
                'Back to Sign In',
                style: AppText.smallBold(size: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OtpVerifyScreen extends StatefulWidget {
  final String title;
  final String subtitle;
  const OtpVerifyScreen({
    super.key,
    this.title = 'Verify OTP',
    this.subtitle = 'Enter the 4-digit code to continue.',
  });

  @override
  State<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends State<OtpVerifyScreen> {
  final List<TextEditingController> _boxes = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _nodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _boxes) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const CircleBackButton()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 26),
        children: [
          _authHeader(widget.title, widget.subtitle),
          const SizedBox(height: 34),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < 4; i++)
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border, width: 1.4),
                    boxShadow: AppShadows.soft,
                  ),
                  child: TextField(
                    controller: _boxes[i],
                    focusNode: _nodes[i],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    style: AppText.h1(),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: '',
                    ),
                    onChanged: (v) {
                      if (v.isNotEmpty && i < 3) {
                        _nodes[i + 1].requestFocus();
                      } else if (v.isEmpty && i > 0) {
                        _nodes[i - 1].requestFocus();
                      }
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 28),
          GlossyButton(
            text: 'Verify & Continue',
            icon: Icons.verified_rounded,
            onTap: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const MainShell()),
              );
            },
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Didn\'t get the code?  ', style: AppText.muted(size: 13.5)),
              GestureDetector(
                onTap: () => showAppSnack(
                  context,
                  'A new code has been sent',
                  icon: Icons.send_rounded,
                ),
                child: Text('Resend', style: AppText.smallBold(size: 13.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
