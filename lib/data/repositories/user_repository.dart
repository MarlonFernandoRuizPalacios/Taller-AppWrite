import 'package:appwrite/appwrite.dart';
import 'package:users/core/constants/appwrite_constants.dart';
import '../../model/user_model.dart';

class TaskRepository {
  final Databases databases;

  TaskRepository(this.databases);

  /// Crear (INSERT)
  Future<TaskModel> createTask(TaskModel task) async {
    final res = await databases.createDocument(
      databaseId: AppwriteConstants.databaseId,
      collectionId: AppwriteConstants.collectionId,
      documentId: ID.unique(),
      data: task.toJson(),
    );
    // Appwrite devuelve $id dentro del documento
    final data = Map<String, dynamic>.from(res.data);
    data['\$id'] = res.$id;
    return TaskModel.fromJson(data);
  }

  /// Listar (SELECT *)
  Future<List<TaskModel>> getTasks() async {
    final res = await databases.listDocuments(
      databaseId: AppwriteConstants.databaseId,
      collectionId: AppwriteConstants.collectionId,
    );
    return res.documents.map((doc) {
      final data = Map<String, dynamic>.from(doc.data);
      data['\$id'] = doc.$id;
      return TaskModel.fromJson(data);
    }).toList();
  }

  /// Actualizar (UPDATE)
  Future<TaskModel> updateTask(TaskModel task) async {
    if (task.id.isEmpty) {
      throw Exception('El id del documento está vacío.');
    }
    final res = await databases.updateDocument(
      databaseId: AppwriteConstants.databaseId,
      collectionId: AppwriteConstants.collectionId,
      documentId: task.id,
      data: task.toJson(),
    );
    final data = Map<String, dynamic>.from(res.data);
    data['\$id'] = res.$id;
    return TaskModel.fromJson(data);
  }

  /// Eliminar (DELETE)
  Future<void> deleteTask(String id) async {
    await databases.deleteDocument(
      databaseId: AppwriteConstants.databaseId,
      collectionId: AppwriteConstants.collectionId,
      documentId: id,
    );
  }
}
