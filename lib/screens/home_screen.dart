import 'package:flutter/material.dart';
import 'pacientes_screen.dart';
import 'citas_screen.dart';
import 'calendario_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Agenda Médica')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            Card(
              color: Colors.teal[100],
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => PacientesScreen()));
                },
                child: Center(child: Text('Pacientes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ),
            ),
            Card(
              color: Colors.orange[100],
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CitasScreen()));
                },
                child: Center(child: Text('Citas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ),
            ),
            Card(
              color: Colors.blue[100],
              child: InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CalendarioScreen()));
                },
                child: Center(child: Text('Calendario', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
