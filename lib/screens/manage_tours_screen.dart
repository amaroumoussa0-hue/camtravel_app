import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'add_tour_screen.dart';

class ManageToursScreen
    extends StatefulWidget {

  const ManageToursScreen({
    super.key,
  });

  @override
  State<ManageToursScreen>
      createState() =>
          _ManageToursScreenState();
}

class _ManageToursScreenState
    extends State<ManageToursScreen> {

  List<dynamic> tours = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    loadTours();
  }

  Future<void> loadTours()
  async {

    final data =

        await ApiService
            .getTours();

    setState(() {

      tours = data;

      isLoading = false;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Manage Tours",
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      floatingActionButton:

          FloatingActionButton(

        backgroundColor:
            Colors.blue,

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        onPressed: () async {

  await Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>

          const AddTourScreen(),
    ),
  );

  loadTours();
},
      ),

      body:

          isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  tours.length,

              itemBuilder:
                  (context, index) {

                final tour =
                    tours[index];

                return Card(

                  margin:
                      const EdgeInsets
                          .all(12),

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                            18),
                  ),

                  child: ListTile(

                    leading:
                        CircleAvatar(

                      backgroundColor:
                          Colors.blue,

                      child: const Icon(

                        Icons.flight,

                        color:
                            Colors.white,
                      ),
                    ),

                    title: Text(
                      tour["title"] ??
                          "",
                    ),

                    subtitle: Text(

                      "${tour["transportType"] ?? ""} • ₺ ${tour["price"] ?? 0}",
                    ),

                    trailing: Row(

                      mainAxisSize:
                          MainAxisSize.min,

                      children: [

                        IconButton(

                          icon: const Icon(
                            Icons.edit,
                            color:
                                Colors.orange,
                          ),

                          onPressed: () async {

  final titleController =

      TextEditingController(
    text: tour["title"],
  );

  final priceController =

      TextEditingController(
    text:
        tour["price"]
            .toString(),
  );

  await showDialog(

    context: context,

    builder: (_) {

      return AlertDialog(

        title: const Text(
          "Edit Tour",
        ),

        content: Column(

          mainAxisSize:
              MainAxisSize.min,

          children: [

            TextField(

              controller:
                  titleController,

              decoration:
                  const InputDecoration(

                labelText:
                    "Title",
              ),
            ),

            TextField(

              controller:
                  priceController,

              decoration:
                  const InputDecoration(

                labelText:
                    "Price",
              ),
            ),
          ],
        ),

        actions: [

          TextButton(

            onPressed: () {

              Navigator.pop(
                  context);
            },

            child: const Text(
              "Cancel",
            ),
          ),

          ElevatedButton(

            onPressed: () async {

              await ApiService
                  .updateTour(

                tour["id"],

                {

                  "title":
                      titleController.text,

                  "price":
                      double.parse(
                        priceController
                            .text,
                      ),

                  "destination":
                      tour["destination"],

                  "transportType":
                      tour["transportType"],
                },
              );

              Navigator.pop(
                  context);

              await loadTours();

              setState(() {});
            },

            child: const Text(
              "Save",
            ),
          ),
        ],
      );
    },
  );
},
                        ),

                        IconButton(

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          onPressed: () async {
await ApiService
    .deleteTour(

  tour["id"].toString(),
);

                            loadTours();
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}