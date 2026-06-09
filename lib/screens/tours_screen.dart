import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../models/tour.dart';

import 'tour_detail_screen.dart';
import 'booking_history_screen.dart';
import 'ai_chat_screen.dart';
import 'admin_dashboard_screen.dart';

class ToursScreen extends StatefulWidget {

  // ✅ CATEGORY TYPE

  final String? type;

  // ✅ FROM / TO
  

  final String? from;

  final String? to;

  const ToursScreen({

    super.key,

    this.type,

    this.from,

    this.to,
  });

  @override
  State<ToursScreen> createState() =>
      _ToursScreenState();
}

class _ToursScreenState
    extends State<ToursScreen> {

  List<Tour> tours = [];

  List<Tour> filteredTours = [];

  bool isLoading = true;

  final TextEditingController
      searchController =
          TextEditingController();
          final TextEditingController
    fromController =
        TextEditingController();

final TextEditingController
    toController =
        TextEditingController();

String selectedType =
    "flight";

  @override
  void initState() {

    super.initState();

    // ✅ FILTERED FETCH

    fetchTours(

      type: widget.type,

      from: widget.from,

      to: widget.to,
    );
  }

  // =========================
  // FETCH TOURS
  // =========================

  Future<void> fetchTours({

    String? type,

    String? from,

    String? to,

  }) async {

    try {

      setState(() {

        isLoading = true;
      });

      final data =
          await ApiService.getTours(

            type: type,

            from: from,

            to: to,
          );

      if (!mounted) return;

      setState(() {

        tours =
            data.map<Tour>(
              (json) =>
                  Tour.fromJson(json),
            ).toList();

        filteredTours = tours;

        isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {

        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(

          content: Text(
            "Hata: $e",
          ),
        ),
      );
    }
  }

  // =========================
  // SEARCH
  // =========================

  void searchTours(
      String query
  ) {

    final results =
        tours.where((tour) {

      final title =
          tour.title.toLowerCase();

      final destination =
          tour.destination
              .toLowerCase();

      final input =
          query.toLowerCase();

      return title.contains(input) ||

          destination.contains(input);

    }).toList();

    setState(() {

      filteredTours = results;
    });
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(
      BuildContext context
  ) {

    return Scaffold(

      appBar: AppBar(

  title: const Text(
    "CamTravel+",
  ),

  backgroundColor:
      Colors.red,

  foregroundColor:
      Colors.white,

  actions: [
IconButton(

  onPressed: () {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) =>

            const AdminDashboardScreen(),
      ),
    );
  },

  icon: const Icon(
    Icons.admin_panel_settings,
  ),
),
   IconButton(

  onPressed: () {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) =>

            const AIChatScreen(),
      ),
    );
  },

  icon: const Icon(
    Icons.smart_toy,
  ),
),
    IconButton(

      onPressed: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>

                const BookingHistoryScreen(),
          ),
        );
      },

      icon: const Icon(
        Icons.history,
      ),
    ),
  ],
),

      body: Column(

        children: [

          // =========================
          // SEARCH
          // =========================
Padding(

  padding:
      const EdgeInsets.all(16),

  child: Column(

    children: [

      TextField(

        controller:
            fromController,

        decoration:
            InputDecoration(

          labelText:
              "Nereden",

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
        height: 15,
      ),

      TextField(

        controller:
            toController,

        decoration:
            InputDecoration(

          labelText:
              "Nereye",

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
        height: 15,
      ),

      DropdownButtonFormField<String>(

        value:
            selectedType,

        items: const [

          DropdownMenuItem(

            value: "flight",

            child:
                Text("Flight"),
          ),

          DropdownMenuItem(

            value: "bus",

            child:
                Text("Bus"),
          ),

          DropdownMenuItem(

            value: "hotel",

            child:
                Text("Hotel"),
          ),
        ],

        onChanged: (value) {

          setState(() {

            selectedType =
                value!;
          });
        },

        decoration:
            InputDecoration(

          labelText:
              "Tür",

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

      SizedBox(

        width:
            double.infinity,

        height: 50,

        child:
            ElevatedButton.icon(

          onPressed: () {

            fetchTours(

              type:
                  selectedType,

              from:
                  fromController.text,

              to:
                  toController.text,
            );
          },

          icon: const Icon(
              Icons.search),

          label:
              const Text("Ara"),

          style:
              ElevatedButton.styleFrom(

            backgroundColor:
                Colors.blue,

            foregroundColor:
                Colors.white,
          ),
        ),
      ),

      const SizedBox(
        height: 20,
      ),
    ],
  ),
),
          Padding(

            padding:
                const EdgeInsets.all(
                    12.0),

            child: TextField(

              controller:
                  searchController,

              onChanged:
                  searchTours,

              decoration:
                  InputDecoration(

                hintText:
                    "Tur veya şehir ara...",

                prefixIcon:
                    const Icon(
                  Icons.search,
                ),

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                          10),
                ),

                filled: true,

                fillColor:
                    Colors.grey[100],
              ),
            ),
          ),

          // =========================
          // LIST
          // =========================

          Expanded(

            child: isLoading

                ? const Center(
                    child:
                        CircularProgressIndicator(),
                  )

                : filteredTours.isEmpty

                    ? const Center(
                        child: Text(
                          "Tur bulunamadı",
                        ),
                      )

                    : ListView.builder(

                        itemCount:
                            filteredTours.length,

                        itemBuilder:
                            (context, index) {

                          final tour =
                              filteredTours[
                                  index];

                          return Card(

                            margin:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),

                            elevation: 3,

                            shape:
                                RoundedRectangleBorder(

                              borderRadius:
                                  BorderRadius.circular(
                                      14),
                            ),

                            child: ListTile(

                              contentPadding:
                                  const EdgeInsets.all(
                                      10),

                              leading:
                                  ClipRRect(

                                borderRadius:
                                    BorderRadius.circular(
                                        8),

                                child:
                                    tour.imageUrl
                                            .isNotEmpty

                                        ? Image.network(

                                            tour.imageUrl,

                                            width: 70,

                                            height: 70,

                                            fit: BoxFit.cover,

                                            errorBuilder:
                                                (
                                              c,
                                              e,
                                              s,
                                            ) {

                                              return const Icon(
                                                Icons.image,
                                                size: 40,
                                              );
                                            },
                                          )

                                        : const Icon(
                                            Icons.image,
                                            size: 40,
                                          ),
                              ),

                              title: Text(

                                tour.title,

                                style:
                                    const TextStyle(

                                  fontWeight:
                                      FontWeight.bold,

                                  fontSize: 16,
                                ),
                              ),

                              subtitle:
                                  Padding(

                                padding:
                                    const EdgeInsets.only(
                                        top: 6),

                                child: Column(

                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,

                                  children: [

                                    Text(
                                      "${tour.fromCity} → ${tour.toCity}",
                                    ),

                                    const SizedBox(
                                      height: 4,
                                    ),

                                    Text(
                                      "${tour.price} ₺",
                                    ),
                                  ],
                                ),
                              ),

                              trailing:
                                  const Icon(
                                Icons.chevron_right,
                              ),

                              onTap: () {

                                Navigator.push(

                                  context,

                                  MaterialPageRoute(

                                    builder: (_) =>

                                        TourDetailScreen(
                                      tour: tour,
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}