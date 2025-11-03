import 'package:flutter/material.dart';
import 'add_task_page.dart';

class TaskDetailsPage extends StatefulWidget {
  final String role;

  const TaskDetailsPage({super.key, required this.role});

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage> {
  List<Map<String, dynamic>> tasks = [
    {
      'title': 'Math Homework',
      'description': 'Solve 10 algebra problems.',
      'deadline': DateTime.now().add(const Duration(days: 3)),
      'done': false,
    },
    {
      'title': 'Science Project',
      'description': 'Build a model of the solar system.',
      'deadline': DateTime.now().add(const Duration(days: 5)),
      'done': false,
    },
  ];

  void _editDeadline(int index) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: tasks[index]['deadline'],
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        tasks[index]['deadline'] = pickedDate;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('📅 Deadline updated successfully!')),
      );
    }
  }

  void _deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('🗑️ Task deleted')));
  }

  void _markDone(int index) {
    setState(() {
      tasks[index]['done'] = true;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('✅ Task marked as done')));
  }

  @override
  Widget build(BuildContext context) {
    final role = widget.role;

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        title: const Text('Task Details'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
            ),
            child: Column(
              children: [
                const Icon(Icons.task_alt, color: Colors.white, size: 50),
                const SizedBox(height: 10),
                Text(
                  role == 'Teacher'
                      ? 'Manage All Tasks'
                      : 'Your Assigned Tasks',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Role: $role',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // Task List Section
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'No tasks available',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      final isDone = task['done'] as bool;
                      final deadline = task['deadline']
                          .toLocal()
                          .toString()
                          .split(' ')[0];

                      return Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDone ? Colors.green.shade50 : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    isDone
                                        ? Icons.check_circle
                                        : Icons.pending_actions,
                                    color: isDone
                                        ? Colors.green
                                        : Colors.deepPurple,
                                    size: 26,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      task['title'],
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: isDone
                                            ? Colors.green.shade700
                                            : Colors.deepPurple.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                task['description'],
                                style: const TextStyle(fontSize: 15),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Deadline: $deadline',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                              const Divider(height: 20, thickness: 1),
                              Align(
                                alignment: Alignment.centerRight,
                                child: role == 'Teacher'
                                    ? Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.edit_calendar,
                                              color: Colors.blue,
                                            ),
                                            tooltip: 'Edit Deadline',
                                            onPressed: () =>
                                                _editDeadline(index),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                            tooltip: 'Delete Task',
                                            onPressed: () => _deleteTask(index),
                                          ),
                                        ],
                                      )
                                    : isDone
                                    ? const Text(
                                        '✅ Completed',
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : ElevatedButton(
                                        onPressed: () => _markDone(index),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.deepPurple,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                        ),
                                        child: const Text('Mark Done'),
                                      ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      //Floating Add Button (for Teacher)
      floatingActionButton: role == 'Teacher'
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddTaskPage()),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
              backgroundColor: Colors.deepPurple,
            )
          : null,
    );
  }
}
