import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/consts/app_constants.dart';
import 'package:sweet_shop/consts/validator.dart';
import 'package:sweet_shop/screens/auth/forgot_password_screen.dart';
import 'package:sweet_shop/screens/auth/register_screen.dart';
import 'package:sweet_shop/screens/root_screen.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              Row(
                children: const [
                  Icon(Icons.cake_rounded, size: 40, color: AppColors.primary),
                  SizedBox(width: 10),
                  Text(
                    AppConstants.appName,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const TitlesTextWidget(label: "Dobrodošli nazad!", fontSize: 22),
              const SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: "Email adresa",
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: MyValidators.emailValidator,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscure,
                      decoration: InputDecoration(
                        hintText: "Lozinka",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                      validator: MyValidators.passwordValidator,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));
                        },
                        child: const Text("Zaboravili ste lozinku?"),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        icon: const Icon(Icons.login, color: Colors.white),
                        label: const Text("Prijavi se", style: TextStyle(color: Colors.white)),
                        onPressed: () { //pokrece validatore
                          if (_formKey.currentState!.validate()) {
                            final success = context.read<AuthProvider>().login(
                              email: _emailController.text.trim(),
                              password: _passwordController.text,
                            );
                            if (success) {
                              Navigator.pushAndRemoveUntil(
                                context, //svez pocetak, ne moze da se vrati na login
                                MaterialPageRoute(builder: (_) => const RootScreen()),
                                (route) => false,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Pogrešan email ili lozinka, ili nalog ne postoji")),
                              );
                            }
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const RootScreen()),
                          (route) => false,
                        );
                      },
                      child: const Text("Nastavi kao gost"),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SubtitleTextWidget(label: "Nemate nalog?", color: AppColors.mutedText),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                          },
                          child: const Text("Registrujte se"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}