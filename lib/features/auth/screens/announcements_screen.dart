import 'package:flutter/material.dart';

import '../../../core/services/announcement_service.dart';

class AnnouncementsScreen extends StatefulWidget {
  final String classId;
  final String className;

  const AnnouncementsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<AnnouncementsScreen> createState() =>
      _AnnouncementsScreenState();
}

class _AnnouncementsScreenState
    extends State<AnnouncementsScreen> {
  List<Map<String, dynamic>> announcements =
      [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAnnouncements();
  }

  Future<void> loadAnnouncements() async {
    try {
      final result =
          await AnnouncementService.instance
              .getAnnouncements(
        widget.classId,
      );

      if (!mounted) return;

      setState(() {
        announcements = result;
        loading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  Future<void> createAnnouncement() async {
    final titleController =
        TextEditingController();

    final messageController =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          'New Announcement',
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [
              TextField(
                controller:
                    titleController,
                decoration:
                    const InputDecoration(
                  labelText: 'Title',
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              TextField(
                controller:
                    messageController,
                maxLines: 4,
                decoration:
                    const InputDecoration(
                  labelText: 'Message',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child:
                const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await AnnouncementService
                  .instance
                  .createAnnouncement(
                classId:
                    widget.classId,
                title:
                    titleController.text,
                message:
                    messageController.text,
              );

              if (!mounted) return;

              Navigator.pop(context);

              loadAnnouncements();
            },
            child:
                const Text('Post'),
          ),
        ],
      ),
    );
  }

  Future<void> deleteAnnouncement(
    String id,
  ) async {
    await AnnouncementService.instance
        .deleteAnnouncement(id);

    loadAnnouncements();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Announcements',
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed:
            createAnnouncement,
        child:
            const Icon(Icons.add),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : announcements.isEmpty
              ? const Center(
                  child: Text(
                    'No announcements yet',
                  ),
                )
              : ListView.builder(
                  itemCount:
                      announcements.length,
                  itemBuilder:
                      (context, index) {
                    final item =
                        announcements[index];

                    return Card(
                      margin:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(
                          item['title'],
                        ),
                        subtitle: Text(
                          item['message'],
                        ),
                        trailing:
                            IconButton(
                          icon:
                              const Icon(
                            Icons.delete,
                            color:
                                Colors.red,
                          ),
                          onPressed: () {
                            deleteAnnouncement(
                              item['id'],
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}