import 'package:get/get.dart';
import '../../model/user_model.dart';
import '../../data/repositories/user_repository.dart';

class TaskController extends GetxController {
  final TaskRepository repository;
  TaskController({required this.repository});

  final RxList<TaskModel> tasks = <TaskModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    try {
      isLoading.value = true;
      error.value = '';
      final list = await repository.getTasks();
      tasks.assignAll(list);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addTask(TaskModel task) async {
    try {
      isLoading.value = true;
      final created = await repository.createTask(task);
      tasks.add(created);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      isLoading.value = true;
      await repository.deleteTask(id);
      tasks.removeWhere((t) => t.id == id);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateTask(TaskModel task) async {
    try {
      isLoading.value = true;
      final updated = await repository.updateTask(task);
      final idx = tasks.indexWhere((t) => t.id == task.id);
      if (idx != -1) tasks[idx] = updated;
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
