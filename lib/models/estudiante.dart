class Estudiante {
  final int id;
  final String nombre;
  final String correo;

  // Reto 1: ciudad del estudiante (viene dentro de address en el JSON).
  final String ciudad;

  const Estudiante({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.ciudad,
  });

  // Convierte el JSON de la API en un objeto Estudiante.
  factory Estudiante.fromJson(Map<String, dynamic> json) {
    return Estudiante(
      id: json['id'] as int,
      nombre: json['name'] as String,
      correo: json['email'] as String,
      ciudad: json['address']['city'] as String,
    );
  }
}
