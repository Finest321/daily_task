import 'package:get/get.dart';
import '../db_helper.dart';

class TaskController extends GetxController {
  var tasks = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final data = await DBHelper().getTasks();
    tasks.assignAll(data.cast<Map<String, dynamic>>());
  }

  Future<void> addTask(Map<String, dynamic> task) async {
    await DBHelper().insertTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await DBHelper().deleteTask(id);
    await loadTasks();
  }

  Future<void> updateTask(Map<String, dynamic> task, int id) async {
    await DBHelper().updateTask(task, id);
    await loadTasks();
  }

  Future<void> markTaskDone(int id, int isDone) async {
    await DBHelper().markTaskDone(id, isDone);
    await loadTasks();
  }
}