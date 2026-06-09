import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'ticket_screen.dart';
import '../models/booking.dart';

import '../services/booking_service.dart';

class BookingScreen
    extends StatefulWidget {

  final String tourId;

  final String title;

  final String description;

  final double price;

  final String type;

  const BookingScreen({

    super.key,

    required this.tourId,

    required this.title,

    required this.description,

    required this.price,
    required this.type,
  });

  @override
  State<BookingScreen>
      createState() =>
          _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {

  // =========================
  // FLIGHT INFO
  // =========================

  final TextEditingController
      fromController =
          TextEditingController();

  final TextEditingController
      toController =
          TextEditingController();

  final TextEditingController
      dateController =
          TextEditingController();

  // =========================
  // PASSENGER
  // =========================

  final TextEditingController
      passengerController =
          TextEditingController();

  // =========================
  // CARD INFO
  // =========================

  final TextEditingController
      cardController =
          TextEditingController();

  final TextEditingController
      nameController =
          TextEditingController();

  final TextEditingController
      monthController =
          TextEditingController();

  final TextEditingController
      yearController =
          TextEditingController();

  final TextEditingController
      cvcController =
          TextEditingController();
  final TextEditingController
        emailController =
        TextEditingController();

  bool isLoading = false;

  // =========================
  // SEAT SYSTEM
  // =========================

  String selectedSeat = "";

  final List<String> bookedSeats = [

    "A1",
    "A2",
    "B4",
    "C3",
    "D5",
    "E2",
  ];

  // =========================
  // PAYMENT
  // =========================

  Future<void> pay() async {

    if (

        fromController.text
            .isEmpty ||

        toController.text
            .isEmpty ||

        dateController.text
            .isEmpty ||

        passengerController
            .text
            .isEmpty ||

        cardController
            .text
            .isEmpty ||

        nameController
            .text
            .isEmpty ||

        monthController
            .text
            .isEmpty ||

        yearController
            .text
            .isEmpty ||

        cvcController
            .text
            .isEmpty ||

        selectedSeat
            .isEmpty

    ) {

      ScaffoldMessenger.of(
              context)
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

    final success =
        await ApiService
            .payAndBook(

      tourId:
          widget.tourId,

      cardNumber:
          cardController.text,

      cardHolder:
          nameController.text,

      month:
          monthController.text,

      year:
          yearController.text,

      cvc:
          cvcController.text,
    );

    if (!mounted) return;

    setState(() {

      isLoading = false;
    });

 if (success) {

  final booking =
      Booking(

    id:
        DateTime.now()
            .millisecondsSinceEpoch
            .toString(),

    title:
        widget.title,

    price:
        widget.price,

    status:
        "CONFIRMED",

    seat:
        selectedSeat,

    date:
        DateTime.now()
            .toString(),

    bookingId:
        DateTime.now()
            .millisecondsSinceEpoch
            .toString(),
  );

  await BookingService
      .saveBooking(
          booking);
          print("BOOKING SAVED");
          await ApiService
    .sendTicketEmail(

  email:
      emailController.text,

  passenger:
      passengerController
          .text,

  title:
      widget.title,

  seat:
      selectedSeat,

  from:
      fromController.text,

  to:
      toController.text,

  date:
      dateController.text,

  price:
      widget.price,
);
  Navigator.pushReplacement(

    context,

    MaterialPageRoute(

      builder: (_) =>

          TicketScreen(

        title:
            widget.title,

        price:
            widget.price,

        bookingId:
            booking.bookingId,

        passengerName:
            passengerController
                .text,

        seatNumber:
            selectedSeat,

        from:
            fromController.text,

        to:
            toController.text,

        date:
            dateController.text,

        gate:
            "A12",

        boardingTime:
            "18:45",

        flightClass:
            "Economy",
      ),
    ),
  );

} else {

  ScaffoldMessenger.of(
          context)
      .showSnackBar(

    const SnackBar(

      content: Text(
        "Ödeme başarısız",
      ),
    ),
  );
}
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Rezervasyon",
        ),

        backgroundColor:
            Colors.red,

        foregroundColor:
            Colors.white,
      ),

      body:
          SingleChildScrollView(

        padding:
            const EdgeInsets.all(
                20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            // =====================
            // TOUR INFO
            // =====================

            Container(

              padding:
                  const EdgeInsets.all(
                      20),

              decoration:
                  BoxDecoration(

                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(
                        18),

                boxShadow: [

                  BoxShadow(

                    color: Colors.black
                        .withValues(
                            alpha:
                                0.08),

                    blurRadius: 10,

                    offset:
                        const Offset(
                            0, 4),
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    widget.title,

                    style:
                        const TextStyle(

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    widget.description,
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Text(

                    "${widget.price} ₺",

                    style:
                        const TextStyle(

                      fontSize: 28,

                      color:
                          Colors.green,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // FLIGHT INFO
            // =====================

            TextField(

              controller:
                  fromController,

              decoration:
                  InputDecoration(

                labelText:
                    "Nereden",

                hintText:
                    "Istanbul",

                prefixIcon:
                    const Icon(
                        Icons.flight_takeoff),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(

              controller:
                  toController,

              decoration:
                  InputDecoration(

                labelText:
                    "Nereye",

                hintText:
                    "Paris",

                prefixIcon:
                    const Icon(
                        Icons.flight_land),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            TextField(

              controller:
                  dateController,

              decoration:
                  InputDecoration(

                labelText:
                    "Tarih",

                hintText:
                    "25 Mayıs 2026",

                prefixIcon:
                    const Icon(
                        Icons.calendar_today),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // PASSENGER
            // =====================

            TextField(

              controller:
                  passengerController,

              decoration:
                  InputDecoration(

                labelText:
                    "Yolcu Adı",

                hintText:
                    "AMAROU MOUSSA",

                prefixIcon:
                    const Icon(
                        Icons.badge),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),
const SizedBox(
  height: 20,
),

TextField(

  controller:
      emailController,

  keyboardType:
      TextInputType.emailAddress,

  decoration:
      InputDecoration(

    labelText:
        "Email",

    hintText:
        "example@gmail.com",

    prefixIcon:
        const Icon(
            Icons.email),

    border:
        OutlineInputBorder(

      borderRadius:
          BorderRadius.circular(
              14),
    ),
  ),
),
            const SizedBox(
              height: 20,
            ),

            // =====================
            // CARD NUMBER
            // =====================

            TextField(

              controller:
                  cardController,

              keyboardType:
                  TextInputType.number,

              decoration:
                  InputDecoration(

                labelText:
                    "Kart Numarası",

                hintText:
                    "1234 5678 9012 3456",

                prefixIcon:
                    const Icon(
                        Icons.credit_card),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // CARD OWNER
            // =====================

            TextField(

              controller:
                  nameController,

              decoration:
                  InputDecoration(

                labelText:
                    "Kart Sahibi",

                hintText:
                    "AMAROU MOUSSA",

                prefixIcon:
                    const Icon(
                        Icons.person),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          14),
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // DATE + CVC
            // =====================

            Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                        monthController,

                    keyboardType:
                        TextInputType.number,

                    decoration:
                        InputDecoration(

                      labelText:
                          "Ay",

                      hintText:
                          "12",

                      prefixIcon:
                          const Icon(
                              Icons.calendar_month),

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                                14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 15,
                ),

                Expanded(

                  child: TextField(

                    controller:
                        yearController,

                    keyboardType:
                        TextInputType.number,

                    decoration:
                        InputDecoration(

                      labelText:
                          "Yıl",

                      hintText:
                          "2029",

                      prefixIcon:
                          const Icon(
                              Icons.date_range),

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                                14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 15,
                ),

                Expanded(

                  child: TextField(

                    controller:
                        cvcController,

                    keyboardType:
                        TextInputType.number,

                    obscureText:
                        true,

                    decoration:
                        InputDecoration(

                      labelText:
                          "CVC",

                      hintText:
                          "123",

                      prefixIcon:
                          const Icon(
                              Icons.lock),

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius.circular(
                                14),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 35,
            ),
            const Text(

  "Koltuk / Oda Seç",

  style: TextStyle(

    fontSize: 22,

    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(
  height: 20,
),

widget.type == "flight"

    ? buildFlightSeats()

    : widget.type == "bus"

        ? buildBusSeats()

        : buildHotelRooms(),

const SizedBox(
  height: 25,
),

Text(

  "Seçilen: $selectedSeat",

  style: const TextStyle(

    fontSize: 18,

    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(
  height: 25,
),

SizedBox(

  width: double.infinity,

  height: 55,

  child: ElevatedButton(

    onPressed:
        isLoading
            ? null
            : pay,

    style:
        ElevatedButton.styleFrom(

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

    child: isLoading

        ? const CircularProgressIndicator(
            color: Colors.white,
          )

        : const Text(

            "Ödeme Yap",

            style: TextStyle(

              fontSize: 18,

              fontWeight:
                  FontWeight.bold,
            ),
          ),
  ),
),

const SizedBox(
  height: 40,
),
          ],
        ),
      ),
    );
  }
  Widget buildFlightSeats() {

  return Column(

    children: List.generate(

      5,

      (rowIndex) {

        final rowNumber =
            rowIndex + 1;

        return Padding(

          padding:
              const EdgeInsets.symmetric(
                  vertical: 6),

          child: Row(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              buildSeat(
                  "A$rowNumber"),

              buildSeat(
                  "B$rowNumber"),

              buildSeat(
                  "C$rowNumber"),

              const SizedBox(
                  width: 30),

              buildSeat(
                  "D$rowNumber"),

              buildSeat(
                  "E$rowNumber"),

              buildSeat(
                  "F$rowNumber"),
            ],
          ),
        );
      },
    ),
  );
}

Widget buildBusSeats() {

  return Column(

    children: List.generate(

      8,

      (rowIndex) {

        final rowNumber =
            rowIndex + 1;

        return Padding(

          padding:
              const EdgeInsets.symmetric(
                  vertical: 6),

          child: Row(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              buildSeat(
                  "A$rowNumber"),

              buildSeat(
                  "B$rowNumber"),

              const SizedBox(
                  width: 40),

              buildSeat(
                  "C$rowNumber"),

              buildSeat(
                  "D$rowNumber"),
            ],
          ),
        );
      },
    ),
  );
}

Widget buildHotelRooms() {

  final rooms = [

    "101",
    "102",
    "103",
    "201",
    "202",
    "VIP",
  ];

  return Wrap(

    spacing: 12,

    runSpacing: 12,

    children:
        rooms.map((room) {

      final isSelected =
          selectedSeat == room;

      return GestureDetector(

        onTap: () {

          setState(() {

            selectedSeat =
                room;
          });
        },

        child: Container(

          width: 90,

          height: 70,

          alignment:
              Alignment.center,

          decoration:
              BoxDecoration(

            color: isSelected

                ? Colors.blue

                : Colors.green,

            borderRadius:
                BorderRadius.circular(
                    14),
          ),

          child: Text(

            room,

            style:
                const TextStyle(

              color:
                  Colors.white,

              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),
      );
    }).toList(),
  );
}

Widget buildSeat(
    String seat) {

  final isBooked =
      bookedSeats.contains(
          seat);

  final isSelected =
      selectedSeat == seat;

  Color seatColor =
      Colors.green;

  if (isBooked) {

    seatColor = Colors.red;
  }

  if (isSelected) {

    seatColor = Colors.blue;
  }

  return GestureDetector(

    onTap: () {

      if (isBooked) return;

      setState(() {

        selectedSeat = seat;
      });
    },

    child: Container(

      margin:
          const EdgeInsets.all(4),

      width: 42,

      height: 42,

      alignment:
          Alignment.center,

      decoration:
          BoxDecoration(

        color: seatColor,

        borderRadius:
            BorderRadius.circular(
                10),
      ),

      child: Text(

        seat,

        style:
            const TextStyle(

          color: Colors.white,

          fontWeight:
              FontWeight.bold,
        ),
      ),
    ),
  );
}
}