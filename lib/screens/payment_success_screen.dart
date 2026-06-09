import 'package:flutter/material.dart';

class PaymentSuccessScreen
    extends StatelessWidget {

  final String title;

  final String from;

  final String to;

  const PaymentSuccessScreen({

    super.key,

    required this.title,

    required this.from,

    required this.to,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.white,

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(
                  24),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Container(

                padding:
                    const EdgeInsets.all(
                        24),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.green
                          .withValues(
                              alpha: 0.1),

                  shape:
                      BoxShape.circle,
                ),

                child: const Icon(

                  Icons.check_circle,

                  color: Colors.green,

                  size: 100,
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              const Text(

                "Rezervasyon Başarılı",

                style: TextStyle(

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              Text(

                title,

                textAlign:
                    TextAlign.center,

                style: const TextStyle(

                  fontSize: 20,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              Row(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  Text(

                    from,

                    style:
                        const TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const Padding(

                    padding:
                        EdgeInsets.symmetric(
                            horizontal: 10),

                    child: Icon(
                      Icons.arrow_forward,
                    ),
                  ),

                  Text(

                    to,

                    style:
                        const TextStyle(

                      fontSize: 18,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 30,
              ),

              const Text(

                "Biletiniz başarıyla oluşturuldu.\nMail adresinize gönderildi.",

                textAlign:
                    TextAlign.center,

                style: TextStyle(

                  fontSize: 16,

                  color: Colors.grey,
                ),
              ),

              const SizedBox(
                height: 40,
              ),

              SizedBox(

                width:
                    double.infinity,

                height: 55,

                child:
                    ElevatedButton(

                  onPressed: () {

                    Navigator.popUntil(

                      context,

                      (route) =>
                          route.isFirst,
                    );
                  },

                  style:
                      ElevatedButton.styleFrom(

                    backgroundColor:
                        Colors.green,
                  ),

                  child: const Text(

                    "Ana Sayfaya Dön",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}