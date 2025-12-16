import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/cita.dart';
import 'formulario_cita.dart';

class CitasScreen extends StatefulWidget {
  @override
  _CitasScreenState createState() => _CitasScreenState();
}

class _CitasScreenState extends State<CitasScreen> {
  late Box citasBox;

  @override
  void initState() {
    super.initState();
    citasBox = Hive.box('citas');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Citas')),
      body: ValueListenableBuilder(
        valueListenable: citasBox.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) return Center(child: Text('No hay citas'));
          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final map = box.getAt(index);
              final cita = Cita.fromMap(map);
              return Card(
                child: ListTile(
                  title: Text('${cita.paciente} - ${cita.fecha} ${cita.hora}'),
                  subtitle: Text(cita.descripcion),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FormularioCita(cita: cita, index: index)),
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => citasBox.deleteAt(index),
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
          await Navigator.push(context, MaterialPageRoute(builder: (_) => FormularioCita()));
        },
      ),
    );
  }
}
