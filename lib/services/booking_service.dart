import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking.dart';

class BookingService {

  static const String key =
      "bookings";

  static Future<void>
      saveBooking(
    Booking booking,
  ) async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final existing =
        prefs.getStringList(
                key) ??
            [];

    existing.add(
      jsonEncode(
          booking.toJson()),
    );

    await prefs.setStringList(
      key,
      existing,
    );
  }

  static Future<List<Booking>>
      getBookings() async {

    final prefs =
        await SharedPreferences
            .getInstance();

    final data =
        prefs.getStringList(
                key) ??
            [];

    return data.map((e) {

      return Booking.fromJson(
        jsonDecode(e),
      );

    }).toList();
  }
  // =====================
// DELETE BOOKING
// =====================

static Future<void>
    deleteBooking(
  String bookingId,
) async {

  final prefs =
      await SharedPreferences
          .getInstance();

  final data =
      prefs.getStringList(
              key) ??
          [];

  final bookings =
      data.map((e) {

    return Booking.fromJson(
      jsonDecode(e),
    );

  }).toList();

  bookings.removeWhere(

    (booking) =>

        booking.bookingId ==
            bookingId,
  );

  final updated =
      bookings.map((e) {

    return jsonEncode(
        e.toJson());

  }).toList();

  await prefs.setStringList(
    key,
    updated,
  );
}
}