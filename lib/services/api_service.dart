import 'dart:convert';

import 'package:http/http.dart'
    as http;

import 'package:shared_preferences/shared_preferences.dart';

class ApiService {

  // =========================
  // BACKEND URL
  // =========================

  static const String baseUrl =
      "http://localhost:8080/api";

  // =========================
  // LOGIN
  // =========================

  static Future<String?> login(

    String email,

    String password,

  ) async {

    try {

      final response =
          await http.post(

        Uri.parse(
          "$baseUrl/auth/login",
        ),

        headers: {

          "Content-Type":
              "application/json",
        },

        body: jsonEncode({

          "email": email,

          "password":
              password,
        }),
      );

      print(
        "LOGIN STATUS => ${response.statusCode}",
      );

      print(
        "LOGIN BODY => ${response.body}",
      );

      if (response.statusCode ==
          200) {

        final data =
            jsonDecode(
                response.body);

        final prefs =
            await SharedPreferences
                .getInstance();

        final String token =
            data["token"] ?? "";

        final String userEmail =
            data["email"] ??
                email;

        final String fullName =
            data["fullName"] ??
                "Misafir Kullanıcı";

        await prefs.setString(
          "token",
          token,
        );

        await prefs.setString(
          "email",
          userEmail,
        );

        await prefs.setString(
          "fullName",
          fullName,
        );

        print(
          "TOKEN SAVED => $token",
        );

        return token;
      }

      return null;

    } catch (e) {

      print(
        "LOGIN ERROR => $e",
      );

      return null;
    }
  }

  // =========================
  // REGISTER
  // =========================

  static Future<bool> register(

    String fullName,

    String email,

    String phone,

    String password,

  ) async {

    try {

      final response =
          await http.post(

        Uri.parse(
          "$baseUrl/auth/register",
        ),

        headers: {

          "Content-Type":
              "application/json",
        },

        body: jsonEncode({

          "fullName":
              fullName,

          "email": email,

          "phone": phone,

          "password":
              password,
        }),
      );

      print(
        "REGISTER STATUS => ${response.statusCode}",
      );

      return response.statusCode ==
              200 ||
          response.statusCode ==
              201;

    } catch (e) {

      print(
        "REGISTER ERROR => $e",
      );

      return false;
    }
  }

  // =========================
  // GET TOURS
  // =========================

  static Future<List<dynamic>>
      getTours({

    String? type,

    String? from,

    String? to,

  }) async {

    try {

      String url =
          "$baseUrl/tours";

      // =====================
      // TYPE + FROM + TO
      // =====================

      if (

          type != null &&

          from != null &&

          to != null

      ) {

        url =
            "$baseUrl/tours"
            "?type=$type"
            "&from=$from"
            "&to=$to";
      }

      // =====================
      // ONLY TYPE
      // =====================

      else if (type != null) {

        url =
            "$baseUrl/tours?type=$type";
      }

      final response =
          await http.get(
        Uri.parse(url),
      );

      print(
        "TOURS URL => $url",
      );

      print(
        "TOURS STATUS => ${response.statusCode}",
      );

      if (response.statusCode ==
          200) {

        return jsonDecode(
          response.body,
        );
      }

      return [];

    } catch (e) {

      print(
        "TOURS ERROR => $e",
      );

      return [];
    }
  }

  // =========================
  // PAYMENT + BOOKING
  // =========================

  static Future<bool>
      payAndBook({

    required String tourId,

    required String cardNumber,

    required String cardHolder,

    required String month,

    required String year,

    required String cvc,

  }) async {

    try {

      final prefs =
          await SharedPreferences
              .getInstance();

      final String token =
          prefs.getString(
                "token",
              ) ??
              "";

      final String email =
          prefs.getString(
                "email",
              ) ??
              "email@notfound.com";

      final String fullName =
          prefs.getString(
                "fullName",
              ) ??
              "Misafir Kullanıcı";

      print(
        "PAYMENT STARTED",
      );

      print(
        "TOKEN => $token",
      );

      print(
        "TOUR ID => $tourId",
      );

      print(
        "CARD HOLDER => $cardHolder",
      );

      List<String> parts =
          fullName.trim().split(
                " ",
              );

      String firstName =
          parts.isNotEmpty
              ? parts.first
              : "İsimsiz";

      String lastName =
          parts.length > 1
              ? parts
                  .sublist(1)
                  .join(" ")
              : "Kullanıcı";

      final response =
          await http.post(

        Uri.parse(
          "$baseUrl/bookings/pay-and-book",
        ),

        headers: {

          "Content-Type":
              "application/json",

          if (token.isNotEmpty)

            "Authorization":
                "Bearer $token",
        },

        body: jsonEncode({

          "tourId": tourId,

          "cardHolderName":
              cardHolder,

          "cardNumber":
              cardNumber,

          "expireMonth":
              month,

          "expireYear":
              year,

          "cvc": cvc,

          "firstName":
              firstName,

          "lastName":
              lastName,

          "email": email,

          "phoneNumber":
              "05555555555",

          "address":
              "Istanbul",

          "city":
              "Istanbul",

          "zipCode":
              "34000",
        }),
      );

      print(
        "PAYMENT STATUS => ${response.statusCode}",
      );

      print(
        "PAYMENT BODY => ${response.body}",
      );

      if (response.statusCode ==
              200 ||
          response.statusCode ==
              201) {

        print(
          "BOOKING CREATED SUCCESSFULLY",
        );

        return true;
      }

      return false;

    } catch (e) {

      print(
        "PAYMENT ERROR => $e",
      );

      return false;
    }
  }

  // =========================
  // MY BOOKINGS
  // =========================

  static Future<List<dynamic>>
      getMyBookings() async {

    try {

      final prefs =
          await SharedPreferences
              .getInstance();

      final token =
          prefs.getString(
                "token",
              ) ??
              "";

      final response =
          await http.get(

        Uri.parse(
          "$baseUrl/bookings/my-bookings",
        ),

        headers: {

          if (token.isNotEmpty)

            "Authorization":
                "Bearer $token",
        },
      );

      print(
        "BOOKINGS STATUS => ${response.statusCode}",
      );

      print(
        "BOOKINGS BODY => ${response.body}",
      );

      if (response.statusCode ==
          200) {

        return jsonDecode(
          response.body,
        );
      }

      return [];

    } catch (e) {

      print(
        "BOOKINGS ERROR => $e",
      );

      return [];
    }
  }
  static Future<bool>
    sendTicketEmail({

  required String email,

  required String passenger,

  required String title,

  required String seat,

  required String from,

  required String to,

  required String date,

  required double price,
}) async {

  try {

    final response =
        await http.post(

      Uri.parse(
        "$baseUrl/send-ticket",
      ),

      headers: {

        "Content-Type":
            "application/json",
      },

      body: jsonEncode({

        "email": email,

        "passenger":
            passenger,

        "title": title,

        "seat": seat,

        "from": from,

        "to": to,

        "date": date,

        "price": price,
      }),
    );
print(response.statusCode);

print(response.body);
    return response.statusCode
        == 200;

  } catch (e) {

    print(e);

    return false;
  }
}

static Future<Map<String, dynamic>>
    getAdminStats() async {

  try {

    final response =
        await http.get(

      Uri.parse(
        "$baseUrl/admin/dashboard",
      ),
    );

    print(
      response.body,
    );

    if (response.statusCode
        == 200) {

      return jsonDecode(
        response.body,
      );
    }

    return {};

  } catch (e) {

    print(e);

    return {};
  }
}
static Future<String>
    chatAI(
  String message,
) async {

  try {

    final response =
        await http.get(

      Uri.parse(

        "$baseUrl/chat/ask?message=$message",
      ),
    );

    print(response.body);

    return response.body;

  } catch (e) {

    return e.toString();
  }
}


static Future<void>
    deleteTour(
  String id,
) async {

  try {

    await http.delete(

      Uri.parse(
        "$baseUrl/tours/$id",
      ),
    );

  } catch (e) {

    print(e);
  }
}
static Future<List<dynamic>>
    getRecentBookings()
async {

  try {

    final response =
        await http.get(

      Uri.parse(
        "$baseUrl/admin/recent-bookings",
      ),
    );

    if (response.statusCode
        == 200) {

      return jsonDecode(
          response.body);
    }

    return [];

  } catch (e) {

    return [];
  }
}
static Future<List<dynamic>>
    getUsers()
async {

  try {

    final response =
        await http.get(

      Uri.parse(
        "$baseUrl/admin/users",
      ),
    );

    if (response.statusCode
        == 200) {

      return jsonDecode(
          response.body);
    }

    return [];

  } catch (e) {

    return [];
  }
}
static Future<void>
    deleteUser(
  String id,
) async {

  try {

    await http.delete(

      Uri.parse(
        "$baseUrl/admin/users/$id",
      ),
    );

  } catch (e) {

    print(e);
  }
}
static Future<void>
    updateTour(

  String id,

  Map<String, dynamic> data,
) async {

  try {

    await http.put(

      Uri.parse(
        "$baseUrl/tours/$id",
      ),

      headers: {

        "Content-Type":
            "application/json",
      },

      body: jsonEncode(data),
    );

  } catch (e) {

    print(e);
  }
}
static Future<void>
    updateBookingStatus(

  String id,

  String status,
) async {

  try {

    final response =

        await http.put(

      Uri.parse(

        "$baseUrl/bookings/$id/status?status=$status",
      ),
    );

    print(
      response.statusCode,
    );

    print(
      response.body,
    );

  } catch (e) {

    print(e);
  }
}
static Future<List<dynamic>>
    getAllBookings() async {

  try {

    final response =

        await http.get(

      Uri.parse(
        "$baseUrl/bookings",
      ),
    );

    if (response.statusCode
        == 200) {

      return jsonDecode(
        response.body,
      );
    }

    return [];

  } catch (e) {

    print(e);

    return [];
  }
}
}