import 'dart:io';

import 'package:flutter/material.dart';

import 'package:flutter_pdfview/flutter_pdfview.dart';

import 'package:path_provider/path_provider.dart';

import 'package:http/http.dart'
    as http;

class PdfScreen
    extends StatefulWidget {

  final String pdfUrl;

  const PdfScreen({

    super.key,

    required this.pdfUrl,
  });

  @override
  State<PdfScreen>
      createState() =>
          _PdfScreenState();
}

class _PdfScreenState
    extends State<PdfScreen> {

  String? localPath;

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    downloadPdf();
  }

  // =========================
  // DOWNLOAD PDF
  // =========================

  Future<void>
      downloadPdf() async {

    try {

      final response =
          await http.get(
        Uri.parse(
          widget.pdfUrl,
        ),
      );

      final dir =
          await getApplicationDocumentsDirectory();

      final file = File(
        "${dir.path}/ticket.pdf",
      );

      await file.writeAsBytes(
        response.bodyBytes,
      );

      if (!mounted) return;

      setState(() {

        localPath = file.path;

        isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {

        isLoading = false;
      });

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        SnackBar(

          content: Text(
            "PDF yüklenemedi: $e",
          ),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Bilet PDF",
        ),

        backgroundColor:
            Colors.red,

        foregroundColor:
            Colors.white,
      ),

      body: isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : localPath != null

              ? PDFView(
                  filePath:
                      localPath!,
                )

              : const Center(

                  child: Text(
                    "PDF yüklenemedi ❌",
                  ),
                ),
    );
  }
}