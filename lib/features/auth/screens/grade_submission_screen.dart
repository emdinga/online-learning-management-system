import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/submission_service.dart';

class GradeSubmissionScreen extends StatefulWidget {
  final Map<String, dynamic> submission;

  const GradeSubmissionScreen({
    super.key,
    required this.submission,
  });

  @override
  State<GradeSubmissionScreen> createState() =>
      _GradeSubmissionScreenState();
}

class _GradeSubmissionScreenState
    extends State<GradeSubmissionScreen> {
  late TextEditingController gradeController;
  late TextEditingController feedbackController;

  bool saving = false;

  @override
  void initState() {
    super.initState();

    gradeController = TextEditingController(
      text: widget.submission['grade']?.toString() ?? '',
    );

    feedbackController = TextEditingController(
      text: widget.submission['feedback'] ?? '',
    );
  }

  Future<void> saveGrade() async {
    if (gradeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a grade'),
        ),
      );
      return;
    }

    try {
      setState(() {
        saving = true;
      });

      await SubmissionService.instance.gradeSubmission(
        submissionId: widget.submission['id'],
        grade: int.parse(
          gradeController.text.trim(),
        ),
        feedback: feedbackController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Grade saved successfully'),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save grade: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          saving = false;
        });
      }
    }
  }

  Future<void> openSubmission() async {
    final url = widget.submission['submission_url'];

    if (url == null || url.isEmpty) return;

    await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile =
        widget.submission['profiles'];

    final submissionUrl =
        widget.submission['submission_url'];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Grade Submission',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Student',
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      profile?['full_name'] ??
                          profile?['email'] ??
                          'Unknown Student',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.attach_file),
                title: const Text(
                  'Submitted File',
                ),
                subtitle: Text(
                  submissionUrl ??
                      'No file submitted',
                ),
                trailing: const Icon(
                  Icons.open_in_new,
                ),
                onTap: submissionUrl == null
                    ? null
                    : openSubmission,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: gradeController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText: 'Grade',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
                  feedbackController,
              maxLines: 5,
              decoration:
                  const InputDecoration(
                labelText: 'Feedback',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    saving ? null : saveGrade,
                child: saving
                    ? const CircularProgressIndicator()
                    : const Text(
                        'Save Grade',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}