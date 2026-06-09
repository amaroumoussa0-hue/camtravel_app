import 'package:flutter/material.dart';

import '../services/api_service.dart';

class MyBookingsScreen
    extends StatefulWidget {

  const MyBookingsScreen({
    super.key,
  });

  @override
  State<MyBookingsScreen>
      createState() =>
          _MyBookingsScreenState();
}

class _MyBookingsScreenState
    extends State<MyBookingsScreen> {

  List<dynamic> bookings = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    fetchBookings();
  }

  // =========================
  // FETCH BOOKINGS
  // =========================

  Future<void>
      fetchBookings() async {

    setState(() {

      isLoading = true;
    });

    final data =
        await ApiService
            .getMyBookings();

    if (!mounted) return;

    setState(() {

      bookings = data;

      isLoading = false;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Rezervasyonlarım",
        ),

        backgroundColor:
            Colors.red,

        foregroundColor:
            Colors.white,

        actions: [

          IconButton(

            onPressed:
                fetchBookings,

            icon: const Icon(
              Icons.refresh,
            ),
          ),
        ],
      ),

      body: isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : bookings.isEmpty

              ? _buildEmptyState()

              : ListView.builder(

                  padding:
                      const EdgeInsets
                          .all(16),

                  itemCount:
                      bookings.length,

                  itemBuilder:
                      (context,
                          index) {

                    final booking =
                        bookings[index];

                    final tour =
                        booking["tour"];

                    return Container(

                      margin:
                          const EdgeInsets
                              .only(
                                  bottom:
                                      16),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                                18),

                        boxShadow: [

                          BoxShadow(

                            color: Colors
                                .black
                                .withValues(
                                    alpha:
                                        0.08),

                            blurRadius:
                                10,

                            offset:
                                const Offset(
                                    0,
                                    4),
                          ),
                        ],
                      ),

                      child: Padding(

                        padding:
                            const EdgeInsets
                                .all(18),

                        child: Row(

                          children: [

                            // =====================
                            // ICON
                            // =====================

                            Container(

                              width: 60,

                              height:
                                  60,

                              decoration:
                                  BoxDecoration(

                                color: Colors
                                    .green
                                    .withValues(
                                        alpha:
                                            0.12),

                                borderRadius:
                                    BorderRadius.circular(
                                        15),
                              ),

                              child:
                                  const Icon(

                                Icons
                                    .confirmation_num,

                                color: Colors
                                    .green,

                                size: 32,
                              ),
                            ),

                            const SizedBox(
                              width: 16,
                            ),

                            // =====================
                            // INFO
                            // =====================

                            Expanded(

                              child:
                                  Column(

                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(

                                    tour?["title"] ??
                                        "Tur",

                                    style:
                                        const TextStyle(

                                      fontSize:
                                          18,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(
                                    height:
                                        6,
                                  ),

                                  Text(

                                    booking["createdAt"] ??
                                        "",

                                    style:
                                        TextStyle(

                                      color:
                                          Colors.grey[600],
                                    ),
                                  ),

                                  const SizedBox(
                                    height:
                                        8,
                                  ),

                                  Text(

                                    "${tour?["price"] ?? 0} ₺",

                                    style:
                                        const TextStyle(

                                      fontSize:
                                          18,

                                      color:
                                          Colors.green,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // =====================
                            // STATUS
                            // =====================

                            Container(

                              padding:
                                  const EdgeInsets.symmetric(

                                horizontal:
                                    14,

                                vertical:
                                    8,
                              ),

                              decoration:
                                  BoxDecoration(

                                color: Colors
                                    .green,

                                borderRadius:
                                    BorderRadius.circular(
                                        20),
                              ),

                              child:
                                  Text(

                                booking["status"] ??
                                    "CONFIRMED",

                                style:
                                    const TextStyle(

                                  color: Colors
                                      .white,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  // =========================
  // EMPTY STATE
  // =========================

  Widget _buildEmptyState() {

    return Center(

      child: Column(

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(

            Icons.history,

            size: 90,

            color:
                Colors.grey[400],
          ),

          const SizedBox(
            height: 20,
          ),

          Text(

            "Henüz rezervasyon yok",

            style: TextStyle(

              fontSize: 20,

              color:
                  Colors.grey[700],

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(

            "Rezervasyon yaptığınızda\nburada görünecek.",

            textAlign:
                TextAlign.center,

            style: TextStyle(

              color:
                  Colors.grey[600],

              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}