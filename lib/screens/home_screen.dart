import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';   // 👈 for date formatting
import '../db_helper.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var tasks = [].obs;
  String selectedCategory = "Very Important"; // default

  final categories = ["Very Important", "Important", "Others"];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final data = await DBHelper().getTasks();
    tasks.assignAll(data);
  }

  Future<void> _deleteTask(int id) async {
    final confirm = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: Colors.deepPurple[800],
        title: Text("Confirm Delete", style: TextStyle(color: Colors.white)),
        content: Text("Are you sure you want to delete this task?",
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text("Cancel", style: TextStyle(color: Colors.teal)),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await DBHelper().deleteTask(id);
      _loadTasks();
      Get.snackbar("Deleted", "Task removed successfully",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  void _editTask(Map<String, dynamic> task) {
    Get.to(() => AddTaskScreen(), arguments: task)?.then((_) => _loadTasks());
  }

  Future<void> _confirmDone(Map<String, dynamic> task) async {
    final isDone = (task['isDone'] ?? 0) == 1;

    final confirm = await Get.dialog<bool>(
      AlertDialog(
        backgroundColor: Colors.deepPurple[800],
        title: Text(isDone ? "Mark as Undone?" : "Mark as Completed?",
            style: TextStyle(color: Colors.white)),
        content: Text(
          isDone
              ? "Do you want to mark this task as not completed?"
              : "Do you confirm this task is completed?",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text("Cancel", style: TextStyle(color: Colors.teal)),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(isDone ? "Undone" : "Completed",
                style: TextStyle(color: Colors.greenAccent)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final newStatus = isDone ? 0 : 1;
      await DBHelper().markTaskDone(task['id'], newStatus);
      _loadTasks();
    }
  }

  // 👇 Helper to format dates nicely
  String _formatDate(dynamic rawDate) {
    if (rawDate == null) return "";
    try {
      final dt = DateTime.parse(rawDate.toString());
      return DateFormat("d MMM yyyy, h:mm a").format(dt);
    } catch (e) {
      return rawDate.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[900],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[700],
        title: Text(
          "Daily Task",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Category selector FIRST
          Container(
            height: 60,
            padding: EdgeInsets.symmetric(vertical: 10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = cat == selectedCategory;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = cat;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (cat == "Very Important"
                          ? Colors.redAccent
                          : cat == "Important"
                          ? Colors.orangeAccent
                          : Colors.teal)
                          : Colors.deepPurple[700],
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Recent section SECOND (filtered by category)
          Obx(() {
            final categoryTasks = tasks
                .where((t) => t['category'] == selectedCategory)
                .toList();

            final recentTasks = categoryTasks.take(3).toList();
            final remainingTasks = categoryTasks.skip(3).toList();

            return Expanded(
              child: ListView(
                children: [
                  if (recentTasks.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Text("Recent",
                          style: TextStyle(
                              color: Colors.teal,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                    ),
                    ...recentTasks.map((task) => _buildTaskCard(task)),
                  ],

                  if (remainingTasks.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Text("All $selectedCategory Tasks",
                          style: TextStyle(
                              color: Colors.orangeAccent,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    ...remainingTasks.map((task) => _buildTaskCard(task)),
                  ],

                  if (categoryTasks.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Text("No tasks in $selectedCategory",
                            style: TextStyle(color: Colors.white70)),
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: Icon(Icons.add),
        onPressed: () async {
          await Get.to(() => AddTaskScreen());
          _loadTasks();
        },
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task) {
    final isDone = (task['isDone'] ?? 0) == 1;

    return Card(
      color: isDone ? Colors.green[700] : Colors.deepPurple[800],
      child: ListTile(
        leading: IconButton(
          icon: Icon(
            isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isDone ? Colors.tealAccent : Colors.white70,
          ),
          onPressed: () => _confirmDone(task),
        ),
        title: Text(
          task['title'],
          style: TextStyle(color: Colors.white),
        ),
        subtitle: Text(
          "${task['description']}\nStart: ${_formatDate(task['startDateTime'])}", // 👈 formatted
          style: TextStyle(color: Colors.white70),
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: Colors.white),
          onSelected: (value) {
            if (value == 'edit') {
              _editTask(task);
            } else if (value == 'delete') {
              _deleteTask(task['id']);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, color: Colors.teal),
                  SizedBox(width: 8),
                  Text("Edit"),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text("Delete"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}