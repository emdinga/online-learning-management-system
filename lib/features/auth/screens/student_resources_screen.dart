import 'package:flutter/material.dart';

import '../../../core/services/resource_service.dart';

class StudentResourcesScreen extends StatefulWidget {
  final String lessonId;
  final String lessonTitle;

  const StudentResourcesScreen({
    super.key,
    required this.lessonId,
    required this.lessonTitle,
  });

  @override
  State<StudentResourcesScreen> createState() =>
      _StudentResourcesScreenState();
}

class _StudentResourcesScreenState
    extends State<StudentResourcesScreen> {
  List<Map<String, dynamic>> resources = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadResources();
  }

  Future<void> loadResources() async {
    try {
      final result =
          await ResourceService.instance
              .getResources(
        widget.lessonId,
      );

      if (!mounted) return;

      setState(() {
        resources = result;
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
            'Failed to load resources: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.lessonTitle} Resources',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : resources.isEmpty
              ? const Center(
                  child: Text(
                    'No resources available.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadResources,
                  child: ListView.builder(
                    itemCount:
                        resources.length,
                    itemBuilder:
                        (context, index) {
                      final resource =
                          resources[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading:
                              const Icon(
                            Icons.insert_drive_file,
                          ),
                          title: Text(
                            resource['title'] ??
                                'Untitled',
                          ),
                          subtitle: Text(
                            resource['file_url'] ??
                                '',
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}