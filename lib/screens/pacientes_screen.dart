import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/paciente.dart';
import 'formulario_paciente.dart';

class PacientesScreen extends StatefulWidget {
  @override
  _PacientesScreenState createState() => _PacientesScreenState();
}

class _PacientesScreenState extends State<PacientesScreen> {
  late Box pacientesBox;

  @override
  void initState() {
    super.initState();
    pacientesBox = Hive.box('pacientes');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pacientes')),
      body: ValueListenableBuilder(
        valueListenable: pacientesBox.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) return Center(child: Text('No hay pacientes'));
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final map = box.getAt(index);
              final paciente = Paciente.fromMap(map);
              return Card(
                child: ListTile(
                  title: Text(paciente.nombre),
                  subtitle: Text(paciente.telefono),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FormularioPaciente(paciente: paciente, index: index)),
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          box.deleteAt(index);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => FormularioPaciente()));
        },
      ),
    );
  }
}
