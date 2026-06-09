import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';


import 'package:http/http.dart'

as http;

class AddTourScreen
    extends StatefulWidget {

  const AddTourScreen({
    super.key,
  });

  @override
  State<AddTourScreen>
      createState() =>
          _AddTourScreenState();
}

class _AddTourScreenState
    extends State<AddTourScreen> {

  final titleController =
      TextEditingController();

  final destinationController =
      TextEditingController();

  final priceController =
      TextEditingController();

  File? imageFile;

  bool isLoading = false;

  final String baseUrl =
      "http://localhost:8080/api";

  Future<void> pickImage()
  async {

    final picked =

        await ImagePicker()
            .pickImage(

      source:
    ImageSource.gallery,
    );

    if (picked != null) {

      setState(() {

        imageFile =
            File(picked.path);
      });
    }
  }

  Future<void> addTour()
  async {

    if (imageFile == null) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            "Select image",
          ),
        ),
      );

      return;
    }

    setState(() {

      isLoading = true;
    });

    try {
    

      final uri = Uri.parse(
        "$baseUrl/tours",
      );

      final request =

          http.MultipartRequest(
        "POST",
        uri,
      );
      request.headers[
    "Authorization"] =
    "Bearer YOUR_TOKEN";
    

      final tour = {

        "title":
            titleController.text,

        "destination":
            destinationController.text,

        "price":
            double.parse(
              priceController.text,
            ),

        "description":
            "CamTravel Tour",

        "route":
            destinationController.text,

        "capacity":
            50,

        "enrolled":
            0,

        "duration":
            "5 Hours",

        "transportType":
            "flight",

        "fromCity":
            "Unknown",

        "toCity":
            destinationController.text,
      };

      request.fields["tour"] =
          jsonEncode(tour);

      request.files.add(

        await http.MultipartFile
            .fromPath(

          "image",

          imageFile!.path,
        ),
      );

      final response =
          await request.send();

      if (response.statusCode
          == 200) {

        ScaffoldMessenger.of(
                context)
            .showSnackBar(

          const SnackBar(

            content: Text(
              "Tour Added",
            ),
          ),
        );

        Navigator.pop(context);

      } else {

        ScaffoldMessenger.of(
                context)
            .showSnackBar(

          SnackBar(

            content: Text(
              "Error ${response.statusCode}",
            ),
          ),
        );
      }

    } catch (e) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        SnackBar(

          content: Text(
            "$e",
          ),
        ),
      );

    }

    setState(() {

      isLoading = false;
    });
  }

  Widget field(

    String hint,

    TextEditingController c,
  ) {

    return TextField(

      controller: c,

      decoration:
          InputDecoration(

        hintText: hint,

        border:
            OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(
                  14),
        ),
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Add Tour",
        ),

        backgroundColor:
            Colors.blue,

        foregroundColor:
            Colors.white,
      ),

      body: Padding(

        padding:
            const EdgeInsets
                .all(16),

        child: Column(

          children: [

            GestureDetector(

              onTap: pickImage,

              child: Container(

                height: 180,

                width: double.infinity,

                decoration: BoxDecoration(

                  color:
                      Colors.grey[300],

                  borderRadius:
                      BorderRadius.circular(
                          18),
                ),

                child:

                    imageFile == null

                    ? const Icon(

                        Icons.image,

                        size: 80,
                      )

                    : ClipRRect(

                        borderRadius:
                            BorderRadius.circular(
                                18),

                        child:

    kIsWeb

    ? Image.network(

        imageFile!.path,

        fit: BoxFit.cover,
      )

    : Image.file(

        imageFile!,

        fit: BoxFit.cover,
      ),
                      ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            field(
              "Tour Title",
              titleController,
            ),

            const SizedBox(
              height: 14,
            ),

            field(
              "Destination",
              destinationController,
            ),

            const SizedBox(
              height: 14,
            ),

            field(
              "Price",
              priceController,
            ),

            const SizedBox(
              height: 24,
            ),

            SizedBox(

              width:
                  double.infinity,

              height: 60,

              child: ElevatedButton(

                onPressed:

                    isLoading
                    ? null
                    : addTour,

                child:

                    isLoading

                    ? const CircularProgressIndicator()

                    : const Text(
                        "ADD TOUR",
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}