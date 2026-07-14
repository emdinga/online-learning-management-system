import 'package:flutter/material.dart';

import '../../../core/services/assignment_service.dart';
import 'assignment_details_screen.dart';

class AssignmentsScreen extends StatefulWidget {
  final String classId;
  final String className;

  const AssignmentsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<AssignmentsScreen> createState() =>
      _AssignmentsScreenState();
}

class _AssignmentsScreenState
    extends State<AssignmentsScreen> {
  final _service = AssignmentService.instance;

  List<Map<String, dynamic>> assignments = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAssignments();
  }

  Future<void> loadAssignments() async {
    try {
      final result = await _service.getAssignments(
        widget.classId,
      );

      if (!mounted) return;

      setState(() {
        assignments = result;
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
            'Failed to load assignments: $e',
          ),
        ),
      );
    }
  }

  Future<void> createAssignment() async {
    final titleController =
        TextEditingController();

    final instructionsController =
        TextEditingController();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Create Assignment',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Assignment Title',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller:
                      instructionsController,
                  maxLines: 4,
                  decoration:
                      const InputDecoration(
                    labelText:
                        'Instructions',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  dialogContext,
                ).pop();
              },
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                final title =
                    titleController.text.trim();

                if (title.isEmpty) {
                  return;
                }

                if (!dialogContext.mounted) {
                  return;
                }

                Navigator.of(
                  dialogContext,
                ).pop();

                try {
                  await _service.createAssignment(
                    classId:
                        widget.classId,
                    title: title,
                    instructions:
                        instructionsController
                            .text
                            .trim(),
                  );

                  await loadAssignments();

                  if (!mounted) return;

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Assignment created successfully',
                      ),
                    ),
                  );
                } catch (e) {
                  if (!mounted) return;

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Failed to create assignment: $e',
                      ),
                    ),
                  );
                }
              },
              child: const Text(
                'Create',
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteAssignment(
    String assignmentId,
  ) async {
    try {
      await _service.deleteAssignment(
        assignmentId,
      );

      await loadAssignments();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Assignment deleted',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to delete assignment: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Assignments',
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: createAssignment,
        child: const Icon(
          Icons.add,
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : assignments.isEmpty
              ? const Center(
                  child: Text(
                    'No assignments created yet.',
                  ),
                )
              : RefreshIndicator(
                  onRefresh:
                      loadAssignments,
                  child: ListView.builder(
                    itemCount:
                        assignments.length,
                    itemBuilder:
                        (context, index) {
                      final item =
                          assignments[index];

                      return Card(
                        margin:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading:
                              const Icon(
                            Icons.assignment,
                          ),
                          title: Text(
                            item['title'] ??
                                '',
                          ),
                          subtitle: Text(
                            item['instructions'] ??
                                '',
                            maxLines: 2,
                            overflow:
                                TextOverflow
                                    .ellipsis,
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
                              deleteAssignment(
                                item['id'],
                              );
                            },
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AssignmentDetailsScreen(
                                  assignment:
                                      item,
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