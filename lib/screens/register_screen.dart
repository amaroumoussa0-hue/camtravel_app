import 'package:flutter/material.dart';

import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {

  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  // =========================
  // CONTROLLERS
  // =========================
  final fullNameController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool isLoading = false;

  // =========================
  // REGISTER
  // =========================
  void register() async {

    // VALIDATION
    if (

      fullNameController.text.isEmpty ||

      phoneController.text.isEmpty ||

      emailController.text.isEmpty ||

      passwordController.text.isEmpty

    ) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Lütfen tüm alanları doldurun",
          ),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    bool success =
        await ApiService.register(

      fullNameController.text,

      emailController.text,

      phoneController.text,

      passwordController.text,
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    // SUCCESS
    if (success) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Kayıt başarılı!",
          ),
        ),
      );

      Navigator.pop(context);

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Kayıt başarısız",
          ),
        ),
      );
    }
  }

  // =========================
  // DISPOSE
  // =========================
  @override
  void dispose() {

    fullNameController.dispose();

    phoneController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  // =========================
  // BUILD FIELD
  // =========================
  Widget buildField({

    required String hint,

    required TextEditingController controller,

    bool password = false,

    TextInputType keyboard =
        TextInputType.text,

  }) {

    return Padding(

      padding: const EdgeInsets.only(
        bottom: 20,
      ),

      child: TextField(

        controller: controller,

        obscureText: password,

        keyboardType: keyboard,

        decoration: InputDecoration(

          labelText: hint,

          border: OutlineInputBorder(

            borderRadius:
                BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // =========================
  // UI
  // =========================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Kayıt Ol",
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            // =========================
            // FULL NAME
            // =========================
            buildField(

              hint: "Ad Soyad",

              controller:
                  fullNameController,
            ),

            // =========================
            // PHONE
            // =========================
            buildField(

              hint: "Telefon",

              controller:
                  phoneController,

              keyboard:
                  TextInputType.phone,
            ),

            // =========================
            // EMAIL
            // =========================
            buildField(

              hint: "E-posta",

              controller:
                  emailController,

              keyboard:
                  TextInputType.emailAddress,
            ),

            // =========================
            // PASSWORD
            // =========================
            buildField(

              hint: "Şifre",

              controller:
                  passwordController,

              password: true,
            ),

            const SizedBox(
              height: 20,
            ),

            // =========================
            // BUTTON
            // =========================
            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                onPressed:
                    isLoading
                        ? null
                        : register,

                child: isLoading

                    ? const CircularProgressIndicator()

                    : const Text(

                        "Kayıt Ol",

                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}