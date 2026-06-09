class Booking {

  final String id;

  final String title;

  final double price;

  final String status;
  final String seat;

 final String date;

  final String bookingId;

  Booking({

    required this.id,

    required this.title,

    required this.price,

    required this.status,
    required this.seat,

    required this.date,

    required this.bookingId,
  });

  factory Booking.fromJson(
      Map<String, dynamic> json) {

    return Booking(

      id:
          json["id"]
              .toString(),

      title:
          json["tourTitle"] ??
              "",

      price:
          (json["price"] ?? 0)
              .toDouble(),

      status:
          json["status"] ??
              "UNKNOWN",
              seat:
    json["seat"] ?? "",

        date:
          json["date"] ?? "",

      bookingId:
         json["bookingId"] ?? "",
    );
  }
  Map<String, dynamic> toJson() {

  return {

    "id": id,

    "tourTitle": title,

    "price": price,

    "status": status,

    "seat": seat,

    "date": date,

    "bookingId": bookingId,
  };
}
}