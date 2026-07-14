import 'package:flutter/material.dart';

import '../../../core/services/announcement_service.dart';

class StudentAnnouncementsScreen extends StatefulWidget {
  final String classId;
  final String className;

  const StudentAnnouncementsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<StudentAnnouncementsScreen> createState() =>
      _StudentAnnouncementsScreenState();
}

class _StudentAnnouncementsScreenState
    extends State<StudentAnnouncementsScreen> {
  List<Map<String, dynamic>> announcements = [];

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
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load announcements: $e',
          ),
        ),
      );
    }
  }

  String formatDate(dynamic value) {
    if (value == null) {
      return '';
    }

    try {
      final date = DateTime.parse(
        value.toString(),
      );

      return
          '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Announcements',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : announcements.isEmpty
              ? const Center(
                  child: Text(
                    'No announcements available.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh:
                      loadAnnouncements,
                  child: ListView.builder(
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
                        child: Padding(
                          padding:
                              const EdgeInsets.all(
                            16,
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons
                                        .campaign,
                                    color:
                                        Colors.blue,
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Expanded(
                                    child: Text(
                                      item['title'] ??
                                          '',
                                      style:
                                          const TextStyle(
                                        fontSize:
                                            18,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                height: 12,
                              ),

                              Text(
                                item['message'] ??
                                    '',
                              ),

                              const SizedBox(
                                height: 12,
                              ),

                              Align(
                                alignment:
                                    Alignment
                                        .centerRight,
                                child: Text(
                                  formatDate(
                                    item[
                                        'created_at'],
                                  ),
                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.grey,
                                    fontSize:
                                        12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}