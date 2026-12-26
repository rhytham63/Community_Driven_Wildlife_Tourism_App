import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _form = GlobalKey<FormState>();
  final _emailField = GlobalKey<FormFieldState<String>>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _showPassword = false;
  bool _showConfirm = false;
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
    for (final controller in [_name, _email, _password, _confirm]) {
      controller.dispose();
    }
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
    _message('Account created!');
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/dashboard');
      }
    });
  }

  void _goBackToLogin() {
    Navigator.of(context).pop();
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
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('lib/assets/images/signup_hero.png', fit: BoxFit.cover),
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Center(
                child: ClipOval(
                  child: Container(
                    width: 72,
                    height: 72,
                    color: green,
                    child: Image.asset(
                      'lib/assets/icons/rhino_mascot.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
                  _busy ? 'Please wait…' : 'Sign Up',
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

  @override
  Widget build(BuildContext context) {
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
                              'Create Account',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.aleo(
                                fontSize: 32,
                                height: 45 / 32,
                                color: green,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Join and start spotting wildlife',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 15,
                                color: muted,
                              ),
                            ),
                            const SizedBox(height: 24),
                            _field(
                              controller: _name,
                              hint: 'Full Name',
                              icon: Icons.person_outline,
                              autofill: AutofillHints.name,
                              validator: (v) => (v?.trim().isEmpty ?? true)
                                  ? 'Enter your name.'
                                  : null,
                            ),
                            const SizedBox(height: 18),
                            _field(
                              key: _emailField,
                              controller: _email,
                              hint: 'Email',
                              icon: Icons.mail_outline,
                              keyboard: TextInputType.emailAddress,
                              autofill: AutofillHints.email,
                              validator: _validateEmail,
                            ),
                            const SizedBox(height: 18),
                            _field(
                              controller: _password,
                              hint: 'Password',
                              icon: Icons.lock_outline,
                              password: true,
                              revealed: _showPassword,
                              onReveal: () => setState(
                                () => _showPassword = !_showPassword,
                              ),
                              autofill: AutofillHints.newPassword,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return 'Enter your password.';
                                }
                                if (v.length < 8) {
                                  return 'Use at least 8 characters.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                            _field(
                              controller: _confirm,
                              hint: 'Confirm Password',
                              icon: Icons.lock_outline,
                              password: true,
                              revealed: _showConfirm,
                              onReveal: () =>
                                  setState(() => _showConfirm = !_showConfirm),
                              last: true,
                              validator: (v) => v == _password.text
                                  ? null
                                  : 'Passwords don\'t match.',
                            ),
                            const SizedBox(height: 24),
                            _primaryButton(),
                            const SizedBox(height: 16),
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Already have an account?',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: muted,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _busy ? null : _goBackToLogin,
                                  style: TextButton.styleFrom(
                                    foregroundColor: link,
                                  ),
                                  child: const Text('Log In'),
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
