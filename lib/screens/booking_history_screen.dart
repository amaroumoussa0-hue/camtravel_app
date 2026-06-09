import 'package:flutter/material.dart';

import '../models/booking.dart';

import '../services/booking_service.dart';


class BookingHistoryScreen
    extends StatefulWidget {

  const BookingHistoryScreen({
    super.key,
  });

  @override
  State<BookingHistoryScreen>
      createState() =>
          _BookingHistoryScreenState();
}

class _BookingHistoryScreenState
    extends State<BookingHistoryScreen> {

  List<Booking> bookings =
      [];

  @override
  void initState() {

    super.initState();

    loadBookings();
  }

  Future<void>
      loadBookings() async {

    final result =
        await BookingService
            .getBookings();

    setState(() {

      bookings = result.reversed
          .toList();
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
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: bookings.isEmpty

          ? const Center(

              child: Text(
                "Henüz rezervasyon yok",
              ),
            )

          : ListView.builder(

              itemCount:
                  bookings.length,

              itemBuilder:
                  (context, index) {

                final booking =
                    bookings[index];

                return Card(

                  margin:
                      const EdgeInsets.all(
                          12),

                  child: ListTile(

                    leading:
                        const Icon(

                      Icons.airplane_ticket,

                      color: Colors.blue,
                    ),

                    title: Text(
                      booking.title,
                    ),

                    subtitle: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          booking.seat,
                        ),

                        Text(
                          booking.date,
                        ),
                      ],
                    ),

                    trailing: Column(

  mainAxisAlignment:
      MainAxisAlignment.center,

  children: [

    Text(

      "${booking.price.toStringAsFixed(0)} ₺",
    ),

    const SizedBox(
      height: 5,
    ),

    GestureDetector(

      onTap: () async {

        await BookingService
            .deleteBooking(
          booking.bookingId,
        );

        loadBookings();
      },

      child: const Icon(

        Icons.delete,

        color: Colors.red,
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
}