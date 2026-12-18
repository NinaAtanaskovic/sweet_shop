import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/consts/validator.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registracija")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.cake_rounded, size: 60, color: AppColors.accent),
              const SizedBox(height: 10),
              const TitlesTextWidget(label: "Napravite nalog", fontSize: 22),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  hintText: "Ime i prezime",
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: MyValidators.nameValidator,
              ),
              const SizedBox(height: 16),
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
              const SizedBox(height: 16),
              TextFormField(
                controller: _repeatPasswordController,
                obscureText: _obscure,
                decoration: const InputDecoration(
                  hintText: "Ponovite lozinku",
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: (value) => MyValidators.repeatPasswordValidator(
                  value: value,
                  password: _passwordController.text,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  icon: const Icon(Icons.person_add_alt_1_outlined, color: Colors.white),
                  label: const Text("Registruj se", style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final success = context.read<AuthProvider>().register(
                        name: _nameController.text.trim(),
                        email: _emailController.text.trim(),
                        password: _passwordController.text,
                      );
                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Nalog je uspešno napravljen")),
                        ); //vraca nas kao prijavljene na pocetak 
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Nalog sa ovim mejlom već postoji")),
                        );
                      }
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SubtitleTextWidget(label: "Već imate nalog?", color: AppColors.mutedText),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Prijavite se"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}