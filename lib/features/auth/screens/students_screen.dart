import 'package:flutter/material.dart';

class StudentsScreen extends StatefulWidget {
  static const routeName = '/students';

  final String classId;
  final String className;

  const StudentsScreen({
    super.key,
    required this.classId,
    required this.className,
  });

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final List<Map<String, dynamic>> _students = [];

  Future<void> _addStudent() async {
    final controller = TextEditingController();

    final result = await showDialog<String>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Add Student'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Student Name',
              hintText: 'John Smith',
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
                  controller.text.trim(),
                );
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    if (result == null || result.isEmpty) return;

    setState(() {
      _students.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'name': result,
      });
    });
  }

  void _removeStudent(String id) {
    setState(() {
      _students.removeWhere(
        (student) => student['id'] == id,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Student removed'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.className} (${_students.length})',
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addStudent,
        child: const Icon(Icons.person_add),
      ),
      body: _students.isEmpty
          ? const Center(
              child: Text(
                'No students enrolled yet.\nTap + to add students.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(
                      student['name'],
                    ),
                    subtitle: Text(
                      'Student ID: ${student['id']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        _removeStudent(
                          student['id'],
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