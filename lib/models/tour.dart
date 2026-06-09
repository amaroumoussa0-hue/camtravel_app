class Tour {

  final String id;

  final String title;

  final String description;

  final String destination;

  final String route;

  final double price;
  final String type;

  final int capacity;

  final int enrolled;

  final String duration;

  final String imageUrl;

  // ✅ NEW FIELDS

  final String fromCity;

  final String toCity;

  final String transportType;

  Tour({

    required this.id,

    required this.title,

    required this.description,

    required this.destination,

    required this.route,

    required this.price,

    required this.type,

    required this.capacity,

    required this.enrolled,

    required this.duration,

    required this.imageUrl,

    // ✅ NEW

    required this.fromCity,

    required this.toCity,

    required this.transportType,
  });

  factory Tour.fromJson(
    Map<String, dynamic> json,
  ) {

    return Tour(

      id:
          json['id']
              ?.toString() ??
          '',

      title:
          json['title'] ?? '',

      description:
          json['description'] ??
          '',

      destination:
          json['destination'] ??
          'Unknown',

      route:
          json['route'] ??
          'Unknown',

      price:
          (json['price'] ?? 0)
              .toDouble(),

      capacity:
          json['capacity'] ?? 0,

      enrolled:
          json['enrolled'] ?? 0,

      duration:
          json['duration'] ?? '',

      imageUrl:
          json['imageUrl'] ??

          'https://via.placeholder.com/300',

      // ✅ NEW

      fromCity:
          json['fromCity'] ?? '',

      toCity:
          json['toCity'] ?? '',
      transportType:
          json['transportType'] ?? '',
          

      type:
         json["type"] ?? "flight",
    );
  }

  Map<String, dynamic> toJson() {

    return {

      'id': id,

      'title': title,

      'description': description,

      'destination': destination,

      'route': route,

      'price': price,

      'capacity': capacity,

      'enrolled': enrolled,

      'duration': duration,

      'imageUrl': imageUrl,

      // ✅ NEW

      'fromCity': fromCity,

      'toCity': toCity,

      'transportType':
          transportType,
      'type': type,
    };
  }
}