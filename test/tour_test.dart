import 'package:flutter_test/flutter_test.dart';

import 'package:camtravel_app/models/tour.dart';

void main() {

  group(
    'Tour Model Testleri',
    () {

      // =========================
      // FROM JSON TEST
      // =========================

      test(
        'Tour fromJson doğru çalışıyor mu',

        () {

          final Map<String, dynamic>
              json = {

            "id": "1",

            "title": "Paris Tour",

            "description":
                "Eiffel Tower gezisi",

            "destination":
                "Fransa",

            "route":
                "Paris-Merkez",

            "price": 100,

            "capacity": 20,

            "enrolled": 5,

            "duration":
                "3 Gün",

            "imageUrl":
                "https://test.com/img.png",

            // ✅ NEW

            "fromCity":
                "Paris",

            "toCity":
                "Lyon",

            "transportType":
                "flight",
          };

          final tour =
              Tour.fromJson(json);

          expect(
            tour.id,
            "1",
          );

          expect(
            tour.title,
            "Paris Tour",
          );

          expect(
            tour.destination,
            "Fransa",
          );

          expect(
            tour.price,
            100.0,
          );

          expect(
            tour.capacity,
            20,
          );

          // ✅ NEW

          expect(
            tour.fromCity,
            "Paris",
          );

          expect(
            tour.toCity,
            "Lyon",
          );

          expect(
            tour.transportType,
            "flight",
          );
        },
      );

      // =========================
      // EMPTY JSON TEST
      // =========================

      test(

        'Tour null veya boş değerlerde varsayılan sonuç dönmeli',

        () {

          final Map<String, dynamic>
              json = {};

          final tour =
              Tour.fromJson(json);

          expect(
            tour.id,
            "",
          );

          expect(
            tour.title,
            "",
          );

          expect(
            tour.destination,
            "Unknown",
          );

          expect(
            tour.price,
            0.0,
          );

          expect(
            tour.capacity,
            0,
          );

          // ✅ NEW

          expect(
            tour.fromCity,
            "",
          );

          expect(
            tour.toCity,
            "",
          );

          expect(
            tour.transportType,
            "",
          );
        },
      );

      // =========================
      // TO JSON TEST
      // =========================

      test(

        'toJson metodu veriyi doğru formatta çıkarmalı',

        () {

          final tour = Tour(

            id: "2",

            title:
                "Kamerun Gezisi",

            description:
                "Doğa turu",

            destination:
                "Kamerun",

            route:
                "Yaoundé",

            price: 500.0,

            capacity: 15,

            enrolled: 2,

            duration:
                "7 Gün",

            imageUrl:
                "https://test.com/kam.png",
                type: "flight",

            // ✅ NEW

            fromCity:
                "Douala",

            toCity:
                "Yaoundé",

            transportType:
                "bus",
          );

          final json =
              tour.toJson();

          expect(
            json['id'],
            "2",
          );

          expect(
            json['title'],
            "Kamerun Gezisi",
          );

          expect(
            json['destination'],
            "Kamerun",
          );

          expect(
            json['capacity'],
            15,
          );

          // ✅ NEW

          expect(
            json['fromCity'],
            "Douala",
          );

          expect(
            json['toCity'],
            "Yaoundé",
          );

          expect(
            json['transportType'],
            "bus",
          );
        },
      );
    },
  );
}