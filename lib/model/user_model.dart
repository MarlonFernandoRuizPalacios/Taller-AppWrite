class TaskModel {
  /// ID del documento en Appwrite
  final String id;

  /// Campos (todas String)
  final String nombreDueno;
  final String nombreMascota;
  final String tipoMascota; // perro, gato, otro...
  final String razaMascota;
  final String edadMascota;

  TaskModel({
    this.id =
        '', // vacío al crear; Appwrite asigna uno y lo devolvemos desde el repo
    required this.nombreDueno,
    required this.nombreMascota,
    required this.tipoMascota,
    required this.razaMascota,
    required this.edadMascota,
  });

  /// JSON -> Modelo (desde Appwrite)
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: (json['\$id'] ?? json['id'] ?? '') as String,
      nombreDueno: (json['nombreDueno'] ?? '') as String,
      nombreMascota: (json['nombreMascota'] ?? '') as String,
      tipoMascota: (json['tipoMascota'] ?? '') as String,
      razaMascota: (json['razaMascota'] ?? '') as String,
      edadMascota: (json['edadMascota'] ?? '') as String,
    );
  }

  /// Modelo -> JSON (para Appwrite)
  Map<String, dynamic> toJson() {
    return {
      'nombreDueno': nombreDueno,
      'nombreMascota': nombreMascota,
      'tipoMascota': tipoMascota,
      'razaMascota': razaMascota,
      'edadMascota': edadMascota,
    };
  }

  TaskModel copyWith({
    String? id,
    String? nombreDueno,
    String? nombreMascota,
    String? tipoMascota,
    String? razaMascota,
    String? edadMascota,
  }) {
    return TaskModel(
      id: id ?? this.id,
      nombreDueno: nombreDueno ?? this.nombreDueno,
      nombreMascota: nombreMascota ?? this.nombreMascota,
      tipoMascota: tipoMascota ?? this.tipoMascota,
      razaMascota: razaMascota ?? this.razaMascota,
      edadMascota: edadMascota ?? this.edadMascota,
    );
  }
}
