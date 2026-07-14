import 'package:flutter/material.dart';

import '../../../core/services/class_service.dart';
import 'class_details_screen.dart';

class ClassesScreen extends StatefulWidget {
  static const routeName = '/classes';

  final String courseId;
  final String courseTitle;
  final String classCode;

  const ClassesScreen({
    super.key,
    required this.courseId,
    required this.courseTitle,
    required this.classCode,
  });

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  final _service = ClassService.instance;

  List<Map<String, dynamic>> classes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadClasses();
  }

  Future<void> loadClasses() async {
    try {
      final result = await _service.getClasses(
        widget.courseId,
      );

      if (!mounted) return;

      setState(() {
        classes = result;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load classes: $e',
          ),
        ),
      );
    }
  }

  Future<void> createClass() async {
    final controller = TextEditingController();

    final value = await showDialog<String>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Create Class'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Class Name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  controller.text,
                );
              },
              child: const Text('Create'),
            ),
          ],
        );
      },
    );

    if (value == null || value.trim().isEmpty) {
      return;
    }

    try {
      await _service.createClass(
        courseId: widget.courseId,
        className: value.trim(),
      );

      await loadClasses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Class created successfully',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to create class: $e',
          ),
        ),
      );
    }
  }

  Future<void> deleteClass(String classId) async {
    try {
      await _service.deleteClass(classId);

      await loadClasses();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Class deleted'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to delete class: $e',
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
          '${widget.courseTitle} (${classes.length})',
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createClass,
        child: const Icon(Icons.add),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : classes.isEmpty
              ? const Center(
                  child: Text(
                    'No classes yet.\nTap + to create one.',
                    textAlign: TextAlign.center,
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadClasses,
                  child: ListView.builder(
                    itemCount: classes.length,
                    itemBuilder: (context, index) {
                      final item = classes[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.groups,
                          ),
                          title: Text(
                            item['class_name'] ?? '',
                          ),
                          subtitle: Text(
                            'Code: ${item['class_code']}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  deleteClass(
                                    item['id'],
                                  );
                                },
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ClassDetailsScreen(
                                  classId: item['id'],
                                  className: item['class_name'],
                                  classCode: item['class_code'],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}