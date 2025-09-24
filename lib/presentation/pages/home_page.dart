import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';
import '../../model/user_model.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _duenoCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _tipoCtrl = TextEditingController();
  final _razaCtrl = TextEditingController();
  final _edadCtrl = TextEditingController();

  void _submit(TaskController controller) {
    if (_formKey.currentState!.validate()) {
      final task = TaskModel(
        nombreDueno: _duenoCtrl.text.trim(),
        nombreMascota: _nombreCtrl.text.trim(),
        tipoMascota: _tipoCtrl.text.trim(),
        razaMascota: _razaCtrl.text.trim(),
        edadMascota: _edadCtrl.text.trim(),
      );
      controller.addTask(task);
      _duenoCtrl.clear();
      _nombreCtrl.clear();
      _tipoCtrl.clear();
      _razaCtrl.clear();
      _edadCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetX<TaskController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Mascotas (Appwrite)'),
            actions: [
              IconButton(
                onPressed: controller.fetchTasks,
                icon: const Icon(Icons.refresh),
                tooltip: 'Actualizar',
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _duenoCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nombre del dueño',
                        ),
                        validator:
                            (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Requerido'
                                    : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nombreCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nombre de la mascota',
                        ),
                        validator:
                            (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Requerido'
                                    : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _tipoCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Tipo de mascota (perro, gato, otro)',
                        ),
                        validator:
                            (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Requerido'
                                    : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _razaCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Raza de la mascota',
                        ),
                        validator:
                            (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Requerido'
                                    : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _edadCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Edad de la mascota',
                        ),
                        validator:
                            (v) =>
                                (v == null || v.trim().isEmpty)
                                    ? 'Requerido'
                                    : null,
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _submit(controller),
                          icon: const Icon(Icons.save),
                          label: const Text('Guardar'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (controller.isLoading.value) const LinearProgressIndicator(),
                if (controller.error.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      controller.error.value,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    itemCount: controller.tasks.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final t = controller.tasks[i];
                      return ListTile(
                        title: Text('${t.nombreMascota} • ${t.tipoMascota}'),
                        subtitle: Text(
                          'Dueño: ${t.nombreDueno}\nRaza: ${t.razaMascota} • Edad: ${t.edadMascota}',
                        ),
                        isThreeLine: true,
                        trailing: IconButton(
                          tooltip: 'Eliminar',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => controller.deleteTask(t.id),
                        ),
                        onTap: () async {
                          // Ejemplo de actualización rápida: agregar "(edit)" al nombre de la mascota
                          final updated = t.copyWith(
                            nombreMascota: '${t.nombreMascota} (edit)',
                          );
                          await controller.updateTask(updated);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
