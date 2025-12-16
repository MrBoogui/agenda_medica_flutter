import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/cita.dart';
import '../models/paciente.dart';
import 'package:intl/intl.dart';

class FormularioCita extends StatefulWidget {
  final Cita? cita;
  final int? index;

  FormularioCita({this.cita, this.index});

  @override
  _FormularioCitaState createState() => _FormularioCitaState();
}

class _FormularioCitaState extends State<FormularioCita> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController horaCtrl;
  late TextEditingController descripcionCtrl;
  List<Paciente> pacientes = [];
  Paciente? pacienteSeleccionado;
  DateTime fechaSeleccionada = DateTime.now();
  late Box pacientesBox;
  late Box citasBox;

  @override
  void initState() {
    super.initState();
    horaCtrl = TextEditingController(text: widget.cita?.hora ?? '');
    descripcionCtrl = TextEditingController(text: widget.cita?.descripcion ?? '');
    pacientesBox = Hive.box('pacientes');
    citasBox = Hive.box('citas');

    pacientes = pacientesBox.values.map((e) => Paciente.fromMap(e)).toList();
    if (widget.cita != null) {
      pacienteSeleccionado = pacientes.firstWhere((p) => p.nombre == widget.cita!.paciente);
      fechaSeleccionada = DateFormat('yyyy-MM-dd').parse(widget.cita!.fecha);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.cita == null ? 'Nueva Cita' : 'Editar Cita')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: pacientes.isEmpty
            ? Center(child: Text('Agrega primero pacientes'))
            : Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<Paciente>(
                      value: pacienteSeleccionado,
                      items: pacientes
                          .map((p) => DropdownMenuItem(child: Text(p.nombre), value: p))
                          .toList(),
                      onChanged: (v) => setState(() => pacienteSeleccionado = v),
                      decoration: InputDecoration(labelText: 'Paciente'),
                      validator: (v) => v == null ? 'Seleccione un paciente' : null,
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      title: Text('Fecha: ${DateFormat('yyyy-MM-dd').format(fechaSeleccionada)}'),
                      trailing: Icon(Icons.calendar_today),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: fechaSeleccionada,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                        );
                        if (date != null) setState(() => fechaSeleccionada = date);
                      },
                    ),
                    TextFormField(
                      controller: horaCtrl,
                      decoration: InputDecoration(labelText: 'Hora (HH:MM)'),
                      validator: (v) => v!.isEmpty ? 'Ingrese hora' : null,
                    ),
                    TextFormField(
                      controller: descripcionCtrl,
                      decoration: InputDecoration(labelText: 'Descripción'),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      child: Text('Guardar'),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final cita = Cita(
                            paciente: pacienteSeleccionado!.nombre,
                            fecha: DateFormat('yyyy-MM-dd').format(fechaSeleccionada),
                            hora: horaCtrl.text,
                            descripcion: descripcionCtrl.text,
                          );
                          if (widget.cita == null) {
                            citasBox.add(cita.toMap());
                          } else {
                            citasBox.putAt(widget.index!, cita.toMap());
                          }
                          Navigator.pop(context);
                        }
                      },
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
