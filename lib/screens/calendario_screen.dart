import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/cita.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class CalendarioScreen extends StatefulWidget {
  @override
  _CalendarioScreenState createState() => _CalendarioScreenState();
}

class _CalendarioScreenState extends State<CalendarioScreen> {
  late Box citasBox;

  @override
  void initState() {
    super.initState();
    citasBox = Hive.box('citas');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calendario')),
      body: ValueListenableBuilder(
        valueListenable: citasBox.listenable(),
        builder: (context, Box box, _) {
          return TableCalendar(
            focusedDay: DateTime.now(),
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            eventLoader: (day) {
              return box.values
                  .map((e) => Cita.fromMap(e))
                  .where((c) => c.fecha == DateFormat('yyyy-MM-dd').format(day))
                  .toList();
            },
            onDaySelected: (selectedDay, focusedDay) {
              var citasDelDia = box.values
                  .map((e) => Cita.fromMap(e))
                  .where((c) => c.fecha == DateFormat('yyyy-MM-dd').format(selectedDay))
                  .toList();
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('Citas del día'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: citasDelDia.map((c) => Text('${c.hora} - ${c.paciente}')).toList(),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
