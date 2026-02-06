import 'package:flutter/material.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Management System',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const StudentListScreen(),
    );
  }
}

// -------------------- MODEL --------------------
class Student {
  final String name;
  final String rollNo;
  final String course;
  final int marks;

  Student({
    required this.name,
    required this.rollNo,
    required this.course,
    required this.marks,
  });
}

// -------------------- STUDENT LIST SCREEN --------------------
class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final List<Student> _students = [];

  void _addStudent(Student student) {
    setState(() {
      _students.add(student);
    });
  }

  void _deleteStudent(int index) {
    setState(() {
      _students.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Records')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push<Student>(
            context,
            MaterialPageRoute(builder: (_) => const AddStudentScreen()),
          );
          if (result != null) _addStudent(result);
        },
      ),
      body: _students.isEmpty
          ? const Center(child: Text('No student records found'))
          : ListView.builder(
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(student.name),
                    subtitle: Text(
                      'Roll: ${student.rollNo} | Course: ${student.course} | Marks: ${student.marks}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteStudent(index),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// -------------------- ADD STUDENT SCREEN --------------------
class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _rollController = TextEditingController();
  final _courseController = TextEditingController();
  final _marksController = TextEditingController();

  void _saveStudent() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Student(
          name: _nameController.text,
          rollNo: _rollController.text,
          course: _courseController.text,
          marks: int.parse(_marksController.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Student')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Student Name'),
                validator: (value) => value!.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                controller: _rollController,
                decoration: const InputDecoration(labelText: 'Roll Number'),
                validator: (value) => value!.isEmpty ? 'Enter roll number' : null,
              ),
              TextFormField(
                controller: _courseController,
                decoration: const InputDecoration(labelText: 'Course'),
                validator: (value) => value!.isEmpty ? 'Enter course' : null,
              ),
              TextFormField(
                controller: _marksController,
                decoration: const InputDecoration(labelText: 'Marks'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter marks' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveStudent,
                child: const Text('Save Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
