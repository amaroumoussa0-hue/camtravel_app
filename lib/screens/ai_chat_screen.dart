import 'package:flutter/material.dart';

import '../services/api_service.dart';

class AIChatScreen
    extends StatefulWidget {

  const AIChatScreen({
    super.key,
  });

  @override
  State<AIChatScreen>
      createState() =>
          _AIChatScreenState();
}

class _AIChatScreenState
    extends State<AIChatScreen> {

  final TextEditingController
      controller =
          TextEditingController();

  final List<Map<String, String>>
      messages = [];

  bool isLoading = false;

  Future<void> sendMessage()
  async {

    if (controller.text
        .trim()
        .isEmpty) {
      return;
    }

    final userMessage =
        controller.text;

    setState(() {

      messages.add({

        "role": "user",

        "text": userMessage,
      });

      isLoading = true;
    });

    controller.clear();

    final aiResponse =

        await ApiService.chatAI(
      userMessage,
    );

    setState(() {

      messages.add({

        "role": "ai",

        "text": aiResponse,
      });

      isLoading = false;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "CamTravel AI",
        ),

        backgroundColor:
            Colors.green,

        foregroundColor:
            Colors.white,
      ),

      body: Column(

        children: [

          Expanded(

            child:
                ListView.builder(

              padding:
                  const EdgeInsets
                      .all(16),

              itemCount:
                  messages.length,

              itemBuilder:
                  (context, index) {

                final msg =
                    messages[index];

                final isUser =

                    msg["role"] ==
                        "user";

                return Align(

                  alignment:

                      isUser

                      ? Alignment
                          .centerRight

                      : Alignment
                          .centerLeft,

                  child: Container(

                    margin:
                        const EdgeInsets
                            .only(
                                bottom:
                                    12),

                    padding:
                        const EdgeInsets
                            .all(14),

                    decoration:
                        BoxDecoration(

                      color:

                          isUser

                          ? Colors.green

                          : Colors.grey
                              .shade300,

                      borderRadius:
                          BorderRadius
                              .circular(
                                  18),
                    ),

                    child: Text(

                      msg["text"] ?? "",

                      style: TextStyle(

                        color:

                            isUser

                            ? Colors.white

                            : Colors.black,

                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          if (isLoading)

            const Padding(

              padding:
                  EdgeInsets.all(10),

              child:
                  CircularProgressIndicator(),
            ),

          Container(

            padding:
                const EdgeInsets
                    .all(12),

            child: Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                        controller,

                    decoration:
                        InputDecoration(

                      hintText:
                          "Ask CamTravel AI...",

                      border:
                          OutlineInputBorder(

                        borderRadius:
                            BorderRadius
                                .circular(
                                    14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                CircleAvatar(

                  radius: 28,

                  backgroundColor:
                      Colors.green,

                  child: IconButton(

                    onPressed:
                        sendMessage,

                    icon: const Icon(

                      Icons.send,

                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}