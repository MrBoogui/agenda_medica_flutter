import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/paciente.dart';

class FormularioPaciente extends StatefulWidget {
  final Paciente? paciente;
  final int? index;

  FormularioPaciente({this.paciente, this.index});

  @override
  _FormularioPacienteState createState() => _FormularioPacienteState();
}

class _FormularioPacienteState extends State<FormularioPaciente> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nombreCtrl;
  late TextEditingController telefonoCtrl;
  late TextEditingController emailCtrl;
  late Box pacientesBox;

  @override
  void initState() {
    super.initState();
    pacientesBox = Hive.box('pacientes');
    nombreCtrl = TextEditingController(text: widget.paciente?.nombre ?? '');
    telefonoCtrl = TextEditingController(text: widget.paciente?.telefono ?? '');
    emailCtrl = TextEditingController(text: widget.paciente?.email ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.paciente == null ? 'Nuevo Paciente' : 'Editar Paciente')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nombreCtrl,
                decoration: InputDecoration(labelText: 'Nombre'),
                validator: (v) => v!.isEmpty ? 'Campo obligatorio' : null,
              ),
              TextFormField(controller: telefonoCtrl, decoration: InputDecoration(labelText: 'Teléfono')),
              TextFormField(controller: emailCtrl, decoration: InputDecoration(labelText: 'Email')),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Guardar'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final paciente = Paciente(
                      nombre: nombreCtrl.text,
                      telefono: telefonoCtrl.text,
                      email: emailCtrl.text,
                    );
                    if (widget.paciente == null) {
                      pacientesBox.add(paciente.toMap());
                    } else {
                      pacientesBox.putAt(widget.index!, paciente.toMap());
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
