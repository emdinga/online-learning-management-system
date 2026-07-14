import 'package:flutter/material.dart';

import '../../../core/services/assignment_service.dart';

class StudentAssignmentsScreen
    extends StatefulWidget {
  final String classId;
  final String className;

  const StudentAssignmentsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<StudentAssignmentsScreen>
      createState() =>
          _StudentAssignmentsScreenState();
}

class _StudentAssignmentsScreenState
    extends State<StudentAssignmentsScreen> {
  List<Map<String, dynamic>> assignments =
      [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadAssignments();
  }

  Future<void> loadAssignments() async {
    try {
      final result =
          await AssignmentService.instance
              .getAssignments(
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

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load assignments: $e',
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
          '${widget.className} Assignments',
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
                    'No assignments available.',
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
                      final assignment =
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
                            assignment['title'] ??
                                '',
                          ),
                          subtitle: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              Text(
                                assignment[
                                        'instructions'] ??
                                    '',
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                assignment[
                                            'due_date'] ==
                                        null
                                    ? 'No due date'
                                    : 'Due: ${assignment['due_date']}',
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