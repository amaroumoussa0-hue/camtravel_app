import 'package:flutter/material.dart';

import 'package:qr_flutter/qr_flutter.dart';

import '../services/pdf_service.dart';

class TicketScreen
    extends StatelessWidget {

  final String title;

  final double price;

  final String bookingId;

  final String passengerName;

  final String seatNumber;

  final String from;

  final String to;

  final String date;

  final String gate;

  final String boardingTime;

  final String flightClass;

  const TicketScreen({

    super.key,

    required this.title,

    required this.price,

    required this.bookingId,

    required this.passengerName,

    required this.seatNumber,

    required this.from,

    required this.to,

    required this.date,

    required this.gate,

    required this.boardingTime,

    required this.flightClass,
  });

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.grey[200],

      appBar: AppBar(

        title: const Text(
          "Boarding Pass",
        ),

        backgroundColor:
            Colors.red,

        foregroundColor:
            Colors.white,
      ),

      body: Center(

        child: SingleChildScrollView(

          child: Container(

            margin:
                const EdgeInsets.all(
                    20),

            decoration:
                BoxDecoration(

              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(
                      30),

              boxShadow: [

                BoxShadow(

                  color: Colors.black
                      .withValues(
                          alpha: 0.12),

                  blurRadius: 15,

                  offset:
                      const Offset(
                          0, 6),
                ),
              ],
            ),

            child: Column(

              children: [

                // =====================
                // HEADER
                // =====================

                Container(

                  width:
                      double.infinity,

                  padding:
                      const EdgeInsets
                          .all(22),

                  decoration:
                      const BoxDecoration(

                    color: Colors.red,

                    borderRadius:
                        BorderRadius.only(

                      topLeft:
                          Radius.circular(
                              30),

                      topRight:
                          Radius.circular(
                              30),
                    ),
                  ),

                  child: const Column(

                    children: [

                      Icon(

                        Icons.flight,

                        color:
                            Colors.white,

                        size: 42,
                      ),

                      SizedBox(
                        height: 10,
                      ),

                      Text(

                        "CamTravel+",

                        style:
                            TextStyle(

                          color:
                              Colors.white,

                          fontSize: 26,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                // =====================
                // TITLE
                // =====================

                Text(

                  title,

                  textAlign:
                      TextAlign.center,

                  style:
                      const TextStyle(

                    fontSize: 24,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                // =====================
                // PASSENGER
                // =====================

                const Text(

                  "PASSENGER",

                  style: TextStyle(

                    color:
                        Colors.grey,
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(

                  passengerName,

                  style:
                      const TextStyle(

                    fontSize: 22,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 18,
                ),

                // =====================
                // SEAT
                // =====================

                Text(

                  "Seat: $seatNumber",

                  style:
                      const TextStyle(

                    fontSize: 18,

                    fontWeight:
                        FontWeight.w600,
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =====================
                // FROM / TO
                // =====================

                Row(

                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceEvenly,

                  children: [

                    Column(

                      children: [

                        const Text(

                          "FROM",

                          style:
                              TextStyle(

                            color:
                                Colors.grey,
                          ),
                        ),

                        const SizedBox(
                          height: 5,
                        ),

                        Text(

                          from,

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight.bold,

                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),

                    const Icon(

                      Icons.flight,

                      color:
                          Colors.red,

                      size: 36,
                    ),

                    Column(

                      children: [

                        const Text(

                          "TO",

                          style:
                              TextStyle(

                            color:
                                Colors.grey,
                          ),
                        ),

                        const SizedBox(
                          height: 5,
                        ),

                        Text(

                          to,

                          style:
                              const TextStyle(

                            fontWeight:
                                FontWeight.bold,

                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(
                  height: 25,
                ),

                // =====================
                // DATE
                // =====================

                Text(

                  "Date: $date",

                  style:
                      const TextStyle(

                    fontSize: 16,

                    fontWeight:
                        FontWeight.w500,
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                // =====================
                // BOARDING INFO
                // =====================

                Padding(

                  padding:
                      const EdgeInsets
                          .symmetric(
                              horizontal:
                                  30),

                  child: Row(

                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [

                      Column(

                        children: [

                          const Text(

                            "BOARDING",

                            style:
                                TextStyle(

                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Text(

                            boardingTime,

                            style:
                                const TextStyle(

                              fontWeight:
                                  FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      Column(

                        children: [

                          const Text(

                            "GATE",

                            style:
                                TextStyle(

                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Text(

                            gate,

                            style:
                                const TextStyle(

                              fontWeight:
                                  FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      Column(

                        children: [

                          const Text(

                            "CLASS",

                            style:
                                TextStyle(

                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Text(

                            flightClass,

                            style:
                                const TextStyle(

                              fontWeight:
                                  FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =====================
                // PRICE
                // =====================

                Text(

                  "${price.toStringAsFixed(0)} ₺",

                  style:
                      const TextStyle(

                    fontSize: 30,

                    color:
                        Colors.green,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =====================
                // QR CODE
                // =====================

                QrImageView(

                  data: bookingId,

                  version:
                      QrVersions.auto,

                  size: 220,
                ),

                const SizedBox(
                  height: 20,
                ),

                // =====================
                // BOOKING ID
                // =====================

                Text(

                  "Booking ID",

                  style:
                      TextStyle(

                    color:
                        Colors.grey[600],
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(

                  bookingId,

                  style:
                      const TextStyle(

                    fontWeight:
                        FontWeight.bold,

                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =====================
                // STATUS
                // =====================

                Container(

                  padding:
                      const EdgeInsets
                          .symmetric(

                    horizontal: 20,

                    vertical: 10,
                  ),

                  decoration:
                      BoxDecoration(

                    color:
                        Colors.green,

                    borderRadius:
                        BorderRadius.circular(
                            20),
                  ),

                  child: const Text(

                    "CONFIRMED",

                    style: TextStyle(

                      color:
                          Colors.white,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =====================
                // PDF BUTTON
                // =====================

                Padding(

                  padding:
                      const EdgeInsets
                          .symmetric(
                              horizontal:
                                  20),

                  child:
                      SizedBox(

                    width:
                        double.infinity,

                    height: 55,

                    child:
                        ElevatedButton
                            .icon(

                      onPressed:
                          () {

                        PdfService
                            .generateTicket(

                          title:
                              title,

                          price:
                              price,

                          bookingId:
                              bookingId,
                        );
                      },

                      style:
                          ElevatedButton
                              .styleFrom(

                        backgroundColor:
                            Colors.red,

                        foregroundColor:
                            Colors.white,

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
                                  16),
                        ),
                      ),

                      icon:
                          const Icon(
                        Icons.download,
                      ),

                      label:
                          const Text(

                        "PDF İndir",

                        style:
                            TextStyle(

                          fontSize:
                              18,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}