import 'package:hive/hive.dart';
import '../models/paciente.dart';
import '../models/cita.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  DatabaseHelper._privateConstructor();

  late Box pacientesBox;
  late Box citasBox;

  Future<void> init() async {
    pacientesBox = Hive.box('pacientes');
    citasBox = Hive.box('citas');
  }

  List<Paciente> obtenerPacientes() {
    return pacientesBox.values.map((e) => Paciente.fromMap(e)).toList();
  }

  Future<void> insertarPaciente(Paciente paciente) async {
    await pacientesBox.add(paciente.toMap());
  }

  Future<void> actualizarPaciente(int index, Paciente paciente) async {
    await pacientesBox.putAt(index, paciente.toMap());
  }

  Future<void> eliminarPaciente(int index) async {
    await pacientesBox.deleteAt(index);
  }

  List<Cita> obtenerCitas() {
    return citasBox.values.map((e) => Cita.fromMap(e)).toList();
  }

  Future<void> insertarCita(Cita cita) async {
    await citasBox.add(cita.toMap());
  }

  Future<void> actualizarCita(int index, Cita cita) async {
    await citasBox.putAt(index, cita.toMap());
  }

  Future<void> eliminarCita(int index) async {
    await citasBox.deleteAt(index);
  }
}
