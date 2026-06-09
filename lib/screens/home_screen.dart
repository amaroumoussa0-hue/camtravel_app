import 'package:flutter/material.dart';

import 'tours_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  // =========================
  // STATE
  // =========================

  String nereden = "Ankara";

  String nereye = "Kayseri";

  String secilenTarih =
      "26 Nisan Pazar";

  // ✅ CATEGORY

  String selectedType = "bus";

  // ✅ CITY LIST

  final List<String> cities = [

    "Ankara",

    "Istanbul",

    "Kayseri",

    "Izmir",

    "Antalya",

    "Paris",

    "Berlin",

    "Douala",

    "Yaounde",
  ];

  // =========================
  // UI
  // =========================

  @override
  Widget build(
      BuildContext context
  ) {

    return Scaffold(

      backgroundColor:
          Colors.white,

      body: SingleChildScrollView(

        child: Column(

          children: [

            // =========================
            // HEADER
            // =========================

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.only(
                top: 60,
                bottom: 30,
              ),

              decoration:
                  const BoxDecoration(

                color:
                    Color(0xFFD32F2F),

                borderRadius:
                    BorderRadius.vertical(
                  bottom:
                      Radius.circular(
                          30),
                ),
              ),

              child:
                  const Column(

                children: [

                  Text(

                    "CamTravel+",

                    style:
                        TextStyle(

                      color:
                          Colors.white,

                      fontSize: 32,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 6,
                  ),

                  Text(

                    "Güvenli ve Konforlu Yolculuk",

                    style:
                        TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =========================
            // SEARCH CARD
            // =========================

            Padding(

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 16,
              ),

              child: Container(

                decoration:
                    BoxDecoration(

                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          20),

                  border: Border.all(
                    color:
                        Colors.amber,
                    width: 2,
                  ),

                  boxShadow: [

                    BoxShadow(

                      color:
                          Colors.black12,

                      blurRadius: 12,

                      offset:
                          const Offset(
                              0, 5),
                    ),
                  ],
                ),

                child: Column(

                  children: [

                    // =========================
                    // CATEGORY
                    // =========================

                    Padding(

                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 20,
                      ),

                      child: Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceAround,

                        children: [

                          _buildCategory(

                            icon:
                                Icons
                                    .directions_bus,

                            label:
                                "Otobüs",

                            type:
                                "bus",
                          ),

                          _buildCategory(

                            icon:
                                Icons.flight,

                            label:
                                "Uçak",

                            type:
                                "flight",
                          ),

                          _buildCategory(

                            icon:
                                Icons.hotel,

                            label:
                                "Otel",

                            type:
                                "hotel",
                          ),

                          _buildCategory(

                            icon:
                                Icons
                                    .directions_car,

                            label:
                                "Araç",

                            type:
                                "car",
                          ),
                        ],
                      ),
                    ),

                    const Divider(),

                    // =========================
                    // FROM
                    // =========================

                    _buildCityDropdown(

                      title: "NEREDEN",

                      selectedCity:
                          nereden,

                      onChanged:
                          (value) {

                        setState(() {

                          nereden =
                              value!;
                        });
                      },
                    ),

                    const Padding(

                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 50,
                      ),

                      child: Divider(),
                    ),

                    // =========================
                    // TO
                    // =========================

                    _buildCityDropdown(

                      title: "NEREYE",

                      selectedCity:
                          nereye,

                      onChanged:
                          (value) {

                        setState(() {

                          nereye =
                              value!;
                        });
                      },
                    ),

                    const Divider(),

                    // =========================
                    // DATE
                    // =========================

                    InkWell(

                      onTap: () =>
                          _selectDate(
                              context),

                      child: Padding(

                        padding:
                            const EdgeInsets.all(
                                16),

                        child: Row(

                          children: [

                            const Icon(

                              Icons
                                  .calendar_month,

                              color:
                                  Colors.amber,

                              size: 28,
                            ),

                            const SizedBox(
                              width: 15,
                            ),

                            Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                const Text(

                                  "GİDİŞ TARİHİ",

                                  style:
                                      TextStyle(

                                    fontSize:
                                        12,

                                    color:
                                        Colors.grey,

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                Text(

                                  secilenTarih,

                                  style:
                                      const TextStyle(

                                    fontSize:
                                        18,

                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // =========================
                    // SEARCH BUTTON
                    // =========================

                    Padding(

                      padding:
                          const EdgeInsets.all(
                              16),

                      child: SizedBox(

                        width:
                            double.infinity,

                        height: 55,

                        child:
                            ElevatedButton(

                          onPressed: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          ToursScreen(

        type: selectedType,

        from: nereden,

        to: nereye,
      ),
    ),
  );
},

                          style:
                              ElevatedButton.styleFrom(

                            backgroundColor:
                                const Color(
                                    0xFF2E7D32),

                            shape:
                                RoundedRectangleBorder(

                              borderRadius:
                                  BorderRadius.circular(
                                      12),
                            ),
                          ),

                          child: const Text(

                            "SEFER ARA",

                            style:
                                TextStyle(

                              fontSize: 18,

                              color:
                                  Colors.white,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // =========================
      // BOTTOM NAVIGATION
      // =========================

      bottomNavigationBar:

      BottomNavigationBar(

        currentIndex: 0,

        selectedItemColor:
            Colors.red,

        unselectedItemColor:
            Colors.grey,

        onTap: (index) {

          // HOME

          if (index == 0) {

            Navigator.pushReplacement(

              context,

              MaterialPageRoute(

                builder: (_) =>
                    const HomeScreen(),
              ),
            );
          }

          // BOOKINGS

          if (index == 1) {

           
          }
        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(
              Icons.home,
            ),

            label: "Ana Sayfa",
          ),

          BottomNavigationBarItem(

            icon: Icon(
              Icons.confirmation_number,
            ),

            label:
                "Rezervasyonlar",
          ),
        ],
      ),
    );
  
    
  }

  // =========================
  // CATEGORY WIDGET
  // =========================

  Widget _buildCategory({

    required IconData icon,

    required String label,

    required String type,

  }) {

    final bool isSelected =
        selectedType == type;

    return GestureDetector(

      onTap: () {

        setState(() {

          selectedType = type;
        });
      },

      child: Column(

        children: [

          Container(

            padding:
                const EdgeInsets.all(
                    10),

            decoration:
                BoxDecoration(

              color: isSelected

                  ? Colors.red
                      .withValues(
                          alpha: 0.1)

                  : Colors.transparent,

              borderRadius:
                  BorderRadius.circular(
                      12),
            ),

            child: Icon(

              icon,

              color: isSelected

                  ? Colors.red

                  : Colors.grey,

              size: 32,
            ),
          ),

          const SizedBox(
            height: 5,
          ),

          Text(

            label,

            style: TextStyle(

              color: isSelected

                  ? Colors.red

                  : Colors.grey,

              fontWeight: isSelected

                  ? FontWeight.bold

                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // CITY DROPDOWN
  // =========================

  Widget _buildCityDropdown({

    required String title,

    required String selectedCity,

    required Function(String?)
        onChanged,

  }) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: const TextStyle(

              fontSize: 12,

              fontWeight:
                  FontWeight.bold,

              color: Colors.grey,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          Container(

            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            decoration:
                BoxDecoration(

              border: Border.all(
                color: Colors.grey,
              ),

              borderRadius:
                  BorderRadius.circular(
                      12),
            ),

            child:
                DropdownButton<String>(

              value: selectedCity,

              isExpanded: true,

              underline:
                  const SizedBox(),

              items:
                  cities.map((city) {

                return DropdownMenuItem(

                  value: city,

                  child: Text(city),
                );
              }).toList(),

              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // DATE PICKER
  // =========================

  Future<void> _selectDate(
      BuildContext context) async {

    final DateTime? picked =
        await showDatePicker(

      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime.now(),

      lastDate: DateTime(2060),
    );

    if (picked != null) {

      setState(() {

        secilenTarih =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }
}