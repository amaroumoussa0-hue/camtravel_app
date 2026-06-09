import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/api_service.dart';
import 'payment_success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String bookingId;
  final String title;
  final double price;

  const PaymentScreen({
    super.key,
    required this.bookingId,
    required this.title,
    required this.price,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // ✅ Form durumunu kontrol etmek için anahtar
  final _formKey = GlobalKey<FormState>();

  final TextEditingController cardController = TextEditingController();
  final TextEditingController holderController = TextEditingController();
  final TextEditingController monthController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController cvcController = TextEditingController();

  bool isLoading = false;

  // =========================
  // 💳 ÖDEME FONKSİYONU
  // =========================
  Future<void> pay() async {
    // ✅ Form geçerli değilse backend'e asla istek atma
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final success = await ApiService.payAndBook(
        tourId: widget.bookingId,
        cardNumber: cardController.text.trim(),
        cardHolder: holderController.text.trim(),
        month: monthController.text.trim(),
        year: yearController.text.trim(),
        cvc: cvcController.text.trim(),
      );

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ödeme başarılı"), backgroundColor: Colors.green),
        );

        Navigator.pushReplacement(

  context,

  MaterialPageRoute(

    builder: (_) =>

        PaymentSuccessScreen(

      title: widget.title,

      from: "Ankara",

      to: "Kayseri",
    ),
  ),
);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ödeme başarısız. Bilgileri kontrol edin."), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Hata: $e")),
      );
    }
  }

  @override
  void dispose() {
    cardController.dispose();
    holderController.dispose();
    monthController.dispose();
    yearController.dispose();
    cvcController.dispose();
    super.dispose();
  }

  // ✅ GELİŞMİŞ GİRDİ ALANI
  Widget buildField({
    required String hint,
    required TextEditingController controller,
    bool number = false,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        // ✅ maxLength varsa fiziksel olarak yazmayı durdurur
        inputFormatters: [
          if (number) FilteringTextInputFormatter.digitsOnly,
          if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
        ],
        decoration: InputDecoration(
          hintText: hint,
          counterText: "", // Alttaki 0/16 gibi rakamları gizler
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Güvenli Ödeme")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey, // ✅ Formu buraya bağladık
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text("${widget.price} ₺", style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.w600)),
              const Divider(height: 40),

              // 💳 Kart No
              buildField(
                hint: "Kart Numarası (16 Hane)",
                controller: cardController,
                number: true,
                maxLength: 16,
                validator: (v) => (v != null && v.length == 16) ? null : "Eksik numara!",
              ),

              // 👤 Kart Sahibi
              buildField(
                hint: "Kart Sahibi Ad Soyad",
                controller: holderController,
                validator: (v) => (v != null && v.trim().isNotEmpty) ? null : "İsim gerekli",
              ),

              // 📅 Tarih
              Row(
                children: [
                  Expanded(
                    child: buildField(
                      hint: "Ay (AA)",
                      controller: monthController,
                      number: true,
                      maxLength: 2,
                      validator: (v) => (v != null && v.length == 2) ? null : "!",
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: buildField(
                      hint: "Yıl (YY)",
                      controller: yearController,
                      number: true,
                      maxLength: 2,
                      validator: (v) => (v != null && v.length == 2) ? null : "!",
                    ),
                  ),
                ],
              ),

              // 🔒 CVC
              buildField(
                hint: "CVC / CVV",
                controller: cvcController,
                number: true,
                maxLength: 3,
                validator: (v) => (v != null && v.length == 3) ? null : "Geçersiz",
              ),

              const SizedBox(height: 20),

              // 💰 Buton
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : pay, // ✅ validate kontrolü pay() içinde yapılıyor
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Ödemeyi Onayla", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}