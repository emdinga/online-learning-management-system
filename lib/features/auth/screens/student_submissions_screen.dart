import 'package:flutter/material.dart';

import '../../../core/services/submission_service.dart';
import 'grade_submission_screen.dart';

class StudentSubmissionsScreen
    extends StatefulWidget {
  final String assignmentId;
  final String assignmentTitle;

  const StudentSubmissionsScreen({
    super.key,
    required this.assignmentId,
    required this.assignmentTitle,
  });

  @override
  State<StudentSubmissionsScreen>
      createState() =>
          _StudentSubmissionsScreenState();
}

class _StudentSubmissionsScreenState
    extends State<
        StudentSubmissionsScreen> {
  List<Map<String, dynamic>>
      submissions = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadSubmissions();
  }

  Future<void> loadSubmissions() async {
    try {
      final result =
          await SubmissionService
              .instance
              .getSubmissions(
        widget.assignmentId,
      );

      if (!mounted) return;

      setState(() {
        submissions = result;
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
            'Failed to load submissions: $e',
          ),
        ),
      );
    }
  }

  Future<void> openSubmission(
    Map<String, dynamic> submission,
  ) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            GradeSubmissionScreen(
          submission: submission,
        ),
      ),
    );

    await loadSubmissions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.assignmentTitle,
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : submissions.isEmpty
              ? const Center(
                  child: Text(
                    'No submissions yet',
                  ),
                )
              : RefreshIndicator(
                  onRefresh:
                      loadSubmissions,
                  child: ListView.builder(
                    itemCount:
                        submissions.length,
                    itemBuilder:
                        (context, index) {
                      final item =
                          submissions[index];

                      final profile =
                          item['profiles'];

                      final studentName =
                          profile?[
                                  'full_name'] ??
                              profile?[
                                  'email'] ??
                              'Student';

                      final grade =
                          item['grade'];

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
                            studentName,
                          ),
                          subtitle: Text(
                            grade == null
                                ? 'Not graded'
                                : 'Grade: $grade',
                          ),
                          trailing:
                              const Icon(
                            Icons
                                .arrow_forward_ios,
                          ),
                          onTap: () =>
                              openSubmission(
                            item,
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}