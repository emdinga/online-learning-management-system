import 'package:flutter/material.dart';

import 'chat_screen.dart';

class MessagesScreen
    extends StatelessWidget {
  const MessagesScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final conversations = [
      {
        'name':
            'Sarah Johnson',
        'message':
            'I uploaded my homework.',
      },
      {
        'name':
            'John Smith',
        'message':
            'Can we discuss the assignment?',
      },
      {
        'name':
            'Michael Brown',
        'message':
            'Thank you for the feedback.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Messages'),
      ),
      body: ListView.builder(
        itemCount:
            conversations.length,
        itemBuilder:
            (context, index) {
          final item =
              conversations[index];

          return Card(
            margin:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading:
                  const CircleAvatar(
                child: Icon(
                  Icons.person,
                ),
              ),
              title: Text(
                item['name']!,
              ),
              subtitle: Text(
                item['message']!,
              ),
              trailing: const Icon(
                Icons
                    .arrow_forward_ios,
                size: 16,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChatScreen(
                      userName:
                          item['name']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            const SnackBar(
              content: Text(
                'Create New Conversation coming next',
              ),
            ),
          );
        },
        child:
            const Icon(Icons.chat),
      ),
    );
  }
}