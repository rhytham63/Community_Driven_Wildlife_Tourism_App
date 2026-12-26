import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'sign_up_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _emailField = GlobalKey<FormFieldState<String>>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _showPassword = false;
  final bool _busy = false;

  static const Color cream = Color(0xFFF6F1E7);
  static const Color green = Color(0xFF204F36);
  static const Color muted = Color(0xFF657467);
  static const Color ink = Color(0xFF213D2D);
  static const Color link = Color(0xFF2E7D32);
  static const Color border = Color(0xFFD5DFD0);
  static const Color surface = Color(0xFFFFFEFA);
  static const Color greenLight = Color(0x33204F36);
  static const Color white = Colors.white;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  void _submit() {
    if (!(_form.currentState?.validate() ?? false)) return;
    _message('Login successful!');
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/dashboard');
      }
    });
  }

  void _resetPassword() {
    if (!(_emailField.currentState?.validate() ?? false)) return;
    _message('If an account exists, you\'ll receive a reset email.');
  }

  void _openSignUp() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const SignUpPage()));
  }

  OutlineInputBorder _outline(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color),
  );

  Widget _field({
    Key? key,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    String? autofill,
    TextInputType? keyboard,
    bool password = false,
    bool revealed = false,
    VoidCallback? onReveal,
    bool last = false,
  }) {
    return TextFormField(
      key: key,
      controller: controller,
      enabled: !_busy,
      validator: validator,
      obscureText: password && !revealed,
      autocorrect: !password && keyboard != TextInputType.emailAddress,
      enableSuggestions: !password,
      keyboardType: keyboard,
      autofillHints: autofill == null ? null : [autofill],
      textInputAction: last ? TextInputAction.done : TextInputAction.next,
      onFieldSubmitted: last ? (_) => _submit() : null,
      style: const TextStyle(fontSize: 15, color: ink),
      decoration: InputDecoration(
        labelText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        labelStyle: const TextStyle(fontSize: 15, color: muted),
        filled: true,
        fillColor: surface,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 17),
        prefixIcon: Icon(icon, size: 20, color: muted),
        suffixIcon: password
            ? IconButton(
                tooltip: revealed ? 'Hide password' : 'Show password',
                onPressed: _busy ? null : onReveal,
                icon: Icon(
                  revealed
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                  color: muted,
                ),
              )
            : null,
        border: _outline(border),
        enabledBorder: _outline(border),
        focusedBorder: _outline(green),
      ),
    );
  }

  Widget _hero() {
    return AspectRatio(
      aspectRatio: 423 / 264,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
        child: Image.asset(
          'lib/assets/images/login_hero.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _primaryButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: _busy ? null : _submit,
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          backgroundColor: green,
          foregroundColor: white,
          elevation: 3,
          shadowColor: greenLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  _busy ? 'Please wait…' : 'Log In',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            if (!_busy)
              const Positioned(
                right: 0,
                child: Icon(Icons.arrow_forward, size: 22),
              ),
          ],
        ),
      ),
    );
  }

  Widget _googleButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: _busy ? null : () => _message('Google sign-in pressed'),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          backgroundColor: surface,
          foregroundColor: ink,
          side: const BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
              child: const Center(
                child: Text(
                  'G',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Flexible(
              child: Text(
                'Continue with Google',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      color: ink,
      fontSize: 14,
      fontWeight: FontWeight.w700,
    );

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _hero(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 17, 30, 12),
                    child: AutofillGroup(
                      child: Form(
                        key: _form,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Welcome back',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.aleo(
                                fontSize: 32,
                                height: 45 / 32,
                                color: green,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Log in to continue your wildlife adventure',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                color: muted,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const Text('Email', style: labelStyle),
                            const SizedBox(height: 4),
                            _field(
                              key: _emailField,
                              controller: _email,
                              hint: 'you@example.com',
                              icon: Icons.mail_outline,
                              keyboard: TextInputType.emailAddress,
                              autofill: AutofillHints.email,
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const Expanded(
                                  child: Text('Password', style: labelStyle),
                                ),
                                TextButton(
                                  onPressed: _busy ? null : _resetPassword,
                                  style: TextButton.styleFrom(
                                    foregroundColor: link,
                                    padding: EdgeInsets.zero,
                                  ),
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                            _field(
                              controller: _password,
                              hint: 'Enter your password',
                              icon: Icons.lock_outline,
                              password: true,
                              revealed: _showPassword,
                              onReveal: () => setState(
                                () => _showPassword = !_showPassword,
                              ),
                              autofill: AutofillHints.password,
                              last: true,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return 'Enter your password.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),
                            _primaryButton(),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 18),
                              child: Row(
                                children: [
                                  Expanded(child: Divider(color: border)),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 18,
                                    ),
                                    child: Text(
                                      'or',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: muted,
                                      ),
                                    ),
                                  ),
                                  Expanded(child: Divider(color: border)),
                                ],
                              ),
                            ),
                            _googleButton(),
                            const SizedBox(height: 16),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Don\'t have an account?',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: muted,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _busy ? null : _openSignUp,
                                  style: TextButton.styleFrom(
                                    foregroundColor: link,
                                  ),
                                  child: const Text('Sign Up'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
