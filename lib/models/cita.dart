class Cita {
  String paciente;
  String fecha;
  String hora;
  String descripcion;

  Cita({required this.paciente, required this.fecha, required this.hora, required this.descripcion});

  Map<String, dynamic> toMap() => {
    'paciente': paciente,
    'fecha': fecha,
    'hora': hora,
    'descripcion': descripcion,
  };

  factory Cita.fromMap(Map<dynamic, dynamic> map) => Cita(
    paciente: map['paciente'],
    fecha: map['fecha'],
    hora: map['hora'],
    descripcion: map['descripcion'],
  );
}
