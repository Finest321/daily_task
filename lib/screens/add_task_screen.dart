import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../db_helper.dart';
import 'home_screen.dart';

class AddTaskScreen extends StatefulWidget {
  @override
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedCategory = "Others";

  Map<String, dynamic>? editingTask;

  final List<String> categories = ["Very Important", "Important", "Others"];

  @override
  void initState() {
    super.initState();

    // Check if editing
    if (Get.arguments != null) {
      editingTask = Get.arguments as Map<String, dynamic>;
      _titleController.text = editingTask?['title'] ?? '';
      _descriptionController.text = editingTask?['description'] ?? '';
      _selectedCategory = editingTask?['category'] ?? 'Others';

      if (editingTask?['startDateTime'] != null) {
        final dt = DateTime.tryParse(editingTask!['startDateTime']);
        if (dt != null) {
          _selectedDate = dt;
          _selectedTime = TimeOfDay(hour: dt.hour, minute: dt.minute);
        }
      }
    }
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _submitTask() async {
    if (_titleController.text.isEmpty || _selectedDate == null || _selectedTime == null) {
      Get.snackbar("Error", "Please fill all required fields",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    final startDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    final taskData = {
      'title': _titleController.text.trim(),
      'description': _descriptionController.text.trim(),
      'startDateTime': startDateTime.toString(),
      'category': _selectedCategory,
    };

    if (editingTask != null) {
      final id = editingTask!['id'] as int;
      await DBHelper().updateTask(taskData, id);
      Get.snackbar("Updated", "Task updated successfully",
          backgroundColor: Colors.teal, colorText: Colors.white);
    } else {
      await DBHelper().insertTask(taskData);
      Get.snackbar("Success", "Task saved successfully",
          backgroundColor: Colors.teal, colorText: Colors.white);
    }

    Get.offAll(() => HomeScreen());
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[900],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[700],
        title: Text(editingTask != null ? "Edit Task" : "Add Task"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Task Title",
                labelStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.deepPurple[800],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: _descriptionController,
              style: TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Description",
                labelStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.deepPurple[800],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: _selectedCategory,
              dropdownColor: Colors.deepPurple[800],
              decoration: InputDecoration(
                labelText: "Category",
                labelStyle: TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.deepPurple[800],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat, style: TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _pickDate,
                    icon: Icon(Icons.calendar_today),
                    label: Text("Select Date"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _pickTime,
                    icon: Icon(Icons.access_time),
                    label: Text("Select Time"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),

            if (_selectedDate != null || _selectedTime != null)
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_selectedDate != null)
                      Text("Selected Date: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                          style: TextStyle(color: Colors.white)),
                    if (_selectedTime != null)
                      Text("Selected Time: ${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}",
                          style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),

            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _submitTask,
              child: Text(editingTask != null ? "Update Task" : "Save Task"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



