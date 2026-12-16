import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/consts/validator.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Zaboravljena lozinka")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.lock_reset_rounded, size: 60, color: AppColors.primary),
              const SizedBox(height: 16),
              const TitlesTextWidget(label: "Resetuj lozinku", fontSize: 22),
              const SizedBox(height: 6),
              const SubtitleTextWidget(
                label: "Unesite email na koji ćemo poslati link za resetovanje lozinke",
                color: AppColors.mutedText,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: "vas.email@primer.com",
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                validator: MyValidators.emailValidator,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  icon: const Icon(Icons.send, color: Colors.white),
                  label: const Text("Pošalji link", style: TextStyle(color: Colors.white)),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Link za reset je poslat (demo)")),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}