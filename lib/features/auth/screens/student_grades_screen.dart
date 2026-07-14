import 'package:flutter/material.dart';

import '../../../core/services/grade_service.dart';

class StudentGradesScreen
    extends StatefulWidget {
  static const routeName =
      '/student-grades';

  final String classId;
  final String className;

  const StudentGradesScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<StudentGradesScreen>
      createState() =>
          _StudentGradesScreenState();
}

class _StudentGradesScreenState
    extends State<StudentGradesScreen> {
  List<Map<String, dynamic>> grades = [];

  double average = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadGrades();
  }

  Future<void> loadGrades() async {
    try {
      final result =
          await GradeService.instance
              .getStudentGrades();

      final avg =
          await GradeService.instance
              .getAverageGrade();

      if (!mounted) return;

      setState(() {
        grades = result;
        average = avg;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} Grades',
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : ListView(
              padding:
                  const EdgeInsets.all(
                16,
              ),
              children: [
                Card(
                  child: Padding(
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),
                    child: Column(
                      children: const [
                        Icon(
                          Icons.grade,
                          size: 60,
                          color:
                              Colors.orange,
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Text(
                          'Academic Performance',
                          style:
                              TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                Card(
                  child: ListTile(
                    leading:
                        const Icon(
                      Icons.analytics,
                    ),
                    title: const Text(
                      'Average Grade',
                    ),
                    trailing: Text(
                      '${average.toStringAsFixed(1)}%',
                      style:
                          const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                const Text(
                  'Assignment Results',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                if (grades.isEmpty)
                  const Card(
                    child: Padding(
                      padding:
                          EdgeInsets.all(
                        16,
                      ),
                      child: Text(
                        'No grades available yet.',
                      ),
                    ),
                  ),

                ...grades.map(
                  (grade) {
                    final assignment =
                        grade['assignments']
                            as Map<
                              String,
                              dynamic
                            >?;

                    return Card(
                      child: ListTile(
                        leading:
                            const Icon(
                          Icons
                              .assignment_turned_in,
                        ),
                        title: Text(
                          assignment?['title'] ??
                              'Assignment',
                        ),
                        subtitle: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            if (grade[
                                    'feedback'] !=
                                null)
                              Text(
                                grade[
                                    'feedback'],
                              ),
                          ],
                        ),
                        trailing: Text(
                          '${grade['grade']}%',
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight
                                    .bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }
}