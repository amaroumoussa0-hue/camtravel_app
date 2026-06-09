import 'package:flutter/material.dart';
import '../models/tour.dart';

class TourCard extends StatelessWidget {

  final Tour tour;
  final VoidCallback onPressed;

  const TourCard({
    super.key,
    required this.tour,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 5,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      margin: const EdgeInsets.symmetric(vertical: 10),

      child: Column(
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(15),
            ),

            child: Image.network(
              "https://picsum.photos/400/200?random=${tour.id}",
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  tour.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  tour.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      "${tour.price.toStringAsFixed(0)} ₺",

                      style: const TextStyle(
                        color: Colors.green,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    ElevatedButton(
                      onPressed: onPressed,
                      child: const Text("Rezervasyon"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}