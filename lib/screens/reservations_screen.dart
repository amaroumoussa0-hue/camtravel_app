import 'package:flutter/material.dart';

import '../services/api_service.dart';

class ReservationsScreen
    extends StatefulWidget {

  const ReservationsScreen({
    super.key,
  });

  @override
  State<ReservationsScreen>
      createState() =>
          _ReservationsScreenState();
}

class _ReservationsScreenState
    extends State<ReservationsScreen> {

  List<dynamic> bookings = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    loadBookings();
  }

  Future<void> loadBookings()
  async {

    final data =

        await ApiService
            .getAllBookings();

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
          "Reservations",
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body:

          isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : bookings.isEmpty

              ? const Center(
                  child: Text(
                    "No reservations found",
                  ),
                )

              : ListView.builder(

                  itemCount:
                      bookings.length,

                  itemBuilder:
                      (context, index) {

                    final booking =
                        bookings[index];
                        print(booking);

                    return Card(

                      margin:
                          const EdgeInsets
                              .all(12),

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                                18),
                      ),

                      child: Padding(

                        padding:
                            const EdgeInsets
                                .all(16),

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(

                              booking["tour"]
                                      ?["title"] ??
                                  "",

                              style:
                                  const TextStyle(

                                fontSize: 20,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Text(

  "Booking ID: ${booking["id"]}",
),

                            const SizedBox(
                              height: 6,
                            ),

                           Container(

  padding:
      const EdgeInsets.symmetric(

    horizontal: 12,

    vertical: 6,
  ),

  decoration: BoxDecoration(

    color:

        booking["status"] ==
                "CONFIRMED"

            ? Colors.green

            : Colors.red,

    borderRadius:
        BorderRadius.circular(
            12),
  ),

  child: Text(

    booking["status"] ?? "",
    

    style: const TextStyle(

      color: Colors.white,

      fontWeight:
          FontWeight.bold,
    ),
  ),
),

                            const SizedBox(
                              height: 20,
                            ),

                            Row(

                              children: [

                                Expanded(

                                  child:
                                      ElevatedButton(
onPressed: () async {

  print(
    booking["id"],
  );

  await ApiService
      .updateBookingStatus(

    booking["id"].toString(),

    "CONFIRMED",
  );

  await loadBookings();
},

                                    child:
                                        const Text(
                                      "Approve",
                                    ),
                                  ),
                                ),

                                const SizedBox(
                                  width: 10,
                                ),

                                Expanded(

                                  child:
                                      ElevatedButton(

                                    style:
                                        ElevatedButton.styleFrom(

                                      backgroundColor:
                                          Colors.red,
                                    ),

                                    onPressed: () async {

  print(
    booking["id"],
  );

  await ApiService
      .updateBookingStatus(

    booking["id"].toString(),

    "CANCELLED",
  );

  await loadBookings();
},

                                    child:
                                        const Text(
                                      "Cancel",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}