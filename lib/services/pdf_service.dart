import 'dart:typed_data';

import 'package:pdf/pdf.dart';

import 'package:pdf/widgets.dart'
    as pw;

import 'package:printing/printing.dart';

class PdfService {

  static Future<void>
      generateTicket({

    required String title,

    required double price,

    required String bookingId,

  }) async {

    final pdf = pw.Document();

    pdf.addPage(

      pw.Page(

        pageFormat:
            PdfPageFormat.a4,

        build: (context) {

          return pw.Container(

            padding:
                const pw.EdgeInsets.all(
                    30),

            child: pw.Column(

              crossAxisAlignment:
                  pw.CrossAxisAlignment
                      .start,

              children: [

                // =====================
                // HEADER
                // =====================

                pw.Center(

                  child: pw.Text(

                    "CamTravel+ Ticket",

                    style: pw.TextStyle(

                      fontSize: 28,

                      fontWeight:
                          pw.FontWeight.bold,
                    ),
                  ),
                ),

                pw.SizedBox(
                  height: 40,
                ),

                // =====================
                // INFO
                // =====================

                pw.Text(

                  "Tour:",

                  style:
                      pw.TextStyle(

                    fontWeight:
                        pw.FontWeight.bold,

                    fontSize: 18,
                  ),
                ),

                pw.Text(
                  title,
                ),

                pw.SizedBox(
                  height: 20,
                ),

                pw.Text(

                  "Price:",

                  style:
                      pw.TextStyle(

                    fontWeight:
                        pw.FontWeight.bold,

                    fontSize: 18,
                  ),
                ),

                pw.Text(
                  "$price ₺",
                ),

                pw.SizedBox(
                  height: 20,
                ),

                pw.Text(

                  "Booking ID:",

                  style:
                      pw.TextStyle(

                    fontWeight:
                        pw.FontWeight.bold,

                    fontSize: 18,
                  ),
                ),

                pw.Text(
                  bookingId,
                ),

                pw.SizedBox(
                  height: 40,
                ),

                // =====================
                // STATUS
                // =====================

                pw.Container(

                  padding:
                      const pw.EdgeInsets
                          .all(12),

                  decoration:
                      pw.BoxDecoration(

                    color:
                        PdfColors.green,
                  ),

                  child: pw.Text(

                    "CONFIRMED",

                    style:
                        pw.TextStyle(

                      color:
                          PdfColors.white,

                      fontWeight:
                          pw.FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    final Uint8List bytes =
        await pdf.save();

    await Printing.layoutPdf(

      onLayout:
          (format) async => bytes,
    );
  }
}