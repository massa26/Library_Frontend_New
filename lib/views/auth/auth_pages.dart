import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_button.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.signUp});
  final bool signUp;
  @override State<AuthPage> createState() => _AuthPageState();
}
class _AuthPageState extends State<AuthPage> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController(); final email = TextEditingController(); final password = TextEditingController();
  @override void dispose() { name.dispose(); email.dispose(); password.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: AppColors.white,
    body: SafeArea(child: Center(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Form(key: formKey,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Icon(Icons.menu_book_rounded, color: AppColors.primary, size: 58),
        const SizedBox(height: 14), Text(widget.signUp ? 'Create Account' : 'Welcome Back',
          textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8), const Text('Discover your next favorite book', textAlign: TextAlign.center, style: TextStyle(color: AppColors.grey500)),
        const SizedBox(height: 28),
        if (widget.signUp) TextFormField(controller: name, decoration: const InputDecoration(labelText: 'Full name'),
          validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter your name' : null),
        if (widget.signUp) const SizedBox(height: 12),
        TextFormField(controller: email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email'),
          validator: (v) => (v == null || !GetUtils.isEmail(v.trim())) ? 'Enter a valid email' : null),
        const SizedBox(height: 12),
        TextFormField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Password'),
          validator: (v) => (v == null || v.length < 6) ? 'Password must be at least 6 characters' : null),
        const SizedBox(height: 22),
        CustomButton(text: widget.signUp ? 'Sign Up' : 'Sign In', onPressed: () {
          if (formKey.currentState?.validate() ?? false) Get.offAllNamed(AppRoutes.home);
        }),
        TextButton(onPressed: () => Get.offNamed(widget.signUp ? AppRoutes.signIn : AppRoutes.signUp),
          child: Text(widget.signUp ? 'Already have an account? Sign In' : 'Create an account')),
      ]),
    )))));
  }

class CongratulationPage extends StatelessWidget {
  const CongratulationPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(body: Center(child: Padding(padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.check_circle, size: 76, color: AppColors.primary),
      const SizedBox(height: 16), const Text('Congratulations!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8), const Text('Your account is ready.', style: TextStyle(color: AppColors.grey500)),
      const SizedBox(height: 24), CustomButton(text: 'Explore Books', onPressed: () => Get.offAllNamed(AppRoutes.home)),
    ]))));
}
