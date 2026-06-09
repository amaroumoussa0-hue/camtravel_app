import 'package:flutter/material.dart';

import '../models/tour.dart';

import 'booking_screen.dart';

import '../services/favorite_service.dart';
import 'map_screen.dart';

class TourDetailScreen
    extends StatefulWidget {

  final Tour tour;

  const TourDetailScreen({

    super.key,

    required this.tour,
  });

  @override
  State<TourDetailScreen>
      createState() =>
          _TourDetailScreenState();
}

class _TourDetailScreenState
    extends State<TourDetailScreen> {

  bool isFavorite = false;

  @override
  void initState() {

    super.initState();

    loadFavorite();
  }

  Future<void>
      loadFavorite() async {

    final result =
        await FavoriteService
            .isFavorite(
      widget.tour.id,
    );

    setState(() {

      isFavorite = result;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
            Text(widget.tour.title),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,

        actions: [

          IconButton(

            onPressed: () async {

              await FavoriteService
                  .toggleFavorite(
                widget.tour.id,
              );

              loadFavorite();
            },

            icon: Icon(

              isFavorite

                  ? Icons.favorite

                  : Icons
                      .favorite_border,

              color: Colors.red,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Image.network(

              widget.tour.imageUrl
                      .isNotEmpty

                  ? widget
                      .tour.imageUrl

                  : "https://picsum.photos/500/300?random=${widget.tour.id}",

              width: double.infinity,

              height: 250,

              fit: BoxFit.cover,
            ),

            Padding(

              padding:
                  const EdgeInsets.all(
                      20),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    widget.tour.title,

                    style:
                        const TextStyle(

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Row(

                    children: [

                      const Icon(

                        Icons.location_on,

                        color:
                            Colors.red,
                      ),

                      const SizedBox(
                        width: 5,
                      ),

                      Text(

                        widget.tour
                            .destination,

                        style:
                            TextStyle(

                          fontSize: 18,

                          color: Colors
                                  .grey[
                              700],
                        ),
                      ),
                    ],
                  ),

                  const Divider(
                    height: 40,
                  ),

                  Container(

                    padding:
                        const EdgeInsets
                            .all(15),

                    decoration:
                        BoxDecoration(

                      color: Colors.blue
                          .withValues(
                              alpha:
                                  0.1),

                      borderRadius:
                          BorderRadius.circular(
                              10),
                    ),

                    child: Column(

                      children: [

                        _buildInfoRow(

                          Icons.map,

                          "Rota",

                          widget.tour
                              .route,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        _buildInfoRow(

                          Icons.timer,

                          "Süre",

                          widget.tour
                              .duration,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        _buildInfoRow(

                          Icons.people,

                          "Kontenjan",

                          "${widget.tour.enrolled} / ${widget.tour.capacity}",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(

                    "Tur Açıklaması",

                    style: TextStyle(

                      fontSize: 20,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(

                    widget.tour
                        .description,

                    style:
                        const TextStyle(

                      fontSize: 16,

                      height: 1.5,
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  Text(

                    "${widget.tour.price.toStringAsFixed(0)} ₺",

                    style:
                        const TextStyle(

                      fontSize: 32,

                      color:
                          Colors.green,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 30,
                  ),

                  SizedBox(

  width:
      double.infinity,

  height: 55,

  child:
      ElevatedButton.icon(

    onPressed: () {

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) =>

              const MapScreen(

            latitude:
                41.0082,

            longitude:
                28.9784,

            title:
                "Tur Konumu",
          ),
        ),
      );
    },

    icon:
        const Icon(
            Icons.map),

    label:
        const Text(
            "Haritada Gör"),

    style:
        ElevatedButton.styleFrom(

      backgroundColor:
          Colors.green,

      foregroundColor:
          Colors.white,
    ),
  ),
),

const SizedBox(
  height: 20,
),

SizedBox(

  width:
      double.infinity,

  height: 55,

  child:
      ElevatedButton(

    style:
        ElevatedButton.styleFrom(

      backgroundColor:
          Colors.blue,

      foregroundColor:
          Colors.white,

      shape:
          RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(
                15),
      ),
    ),

    onPressed:
        () {

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) =>

              BookingScreen(

            tourId:
                widget
                    .tour
                    .id,

            title:
                widget
                    .tour
                    .title,

            description:
                widget
                    .tour
                    .description,

            price:
                widget
                    .tour
                    .price,

            type:
                widget
                    .tour
                    .type,
          ),
        ),
      );
    },

    child:
        const Text(

      "Rezervasyon Yap",

      style:
          TextStyle(

        fontSize: 18,

        fontWeight:
            FontWeight.bold,
      ),
    ),
  ),
),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(

    IconData icon,

    String label,

    String value,
  ) {

    return Row(

      children: [

        Icon(

          icon,

          size: 20,

          color: Colors.blue,
        ),

        const SizedBox(
          width: 10,
        ),

        Text(

          "$label: ",

          style: const TextStyle(

            fontWeight:
                FontWeight.bold,
          ),
        ),

        Expanded(

          child: Text(value),
        ),
      ],
    );
  }
}