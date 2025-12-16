class Paciente {
  String nombre;
  String telefono;
  String email;

  Paciente({required this.nombre, required this.telefono, required this.email});

  Map<String, dynamic> toMap() => {
    'nombre': nombre,
    'telefono': telefono,
    'email': email,
  };

  factory Paciente.fromMap(Map<dynamic, dynamic> map) => Paciente(
    nombre: map['nombre'],
    telefono: map['telefono'],
    email: map['email'],
  );
}
