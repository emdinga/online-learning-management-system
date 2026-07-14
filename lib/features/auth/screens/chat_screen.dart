import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  final String userName;

  const ChatScreen({
    super.key,
    required this.userName,
  });

  @override
  State<ChatScreen> createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends State<ChatScreen> {
  final TextEditingController
      messageController =
          TextEditingController();

  final List<Map<String, dynamic>>
      messages = [
    {
      'message':
          'Hello Teacher, I uploaded my assignment.',
      'isMe': false,
    },
    {
      'message':
          'Great, I will review it shortly.',
      'isMe': true,
    },
  ];

  void sendMessage() {
    if (messageController.text
        .trim()
        .isEmpty) {
      return;
    }

    setState(() {
      messages.add({
        'message':
            messageController.text.trim(),
        'isMe': true,
      });
    });

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.userName),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding:
                  const EdgeInsets.all(12),
              itemCount:
                  messages.length,
              itemBuilder:
                  (context, index) {
                final msg =
                    messages[index];

                return Align(
                  alignment: msg['isMe']
                      ? Alignment
                          .centerRight
                      : Alignment
                          .centerLeft,
                  child: Container(
                    margin:
                        const EdgeInsets
                            .symmetric(
                      vertical: 4,
                    ),
                    padding:
                        const EdgeInsets
                            .all(12),
                    decoration:
                        BoxDecoration(
                      color:
                          msg['isMe']
                              ? Colors
                                  .blue
                              : Colors
                                  .grey
                                  .shade300,
                      borderRadius:
                          BorderRadius
                              .circular(
                        12,
                      ),
                    ),
                    child: Text(
                      msg['message'],
                      style: TextStyle(
                        color:
                            msg['isMe']
                                ? Colors
                                    .white
                                : Colors
                                    .black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.all(
                12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller:
                          messageController,
                      decoration:
                          const InputDecoration(
                        hintText:
                            'Type a message...',
                        border:
                            OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  IconButton(
                    onPressed:
                        sendMessage,
                    icon: const Icon(
                      Icons.send,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}