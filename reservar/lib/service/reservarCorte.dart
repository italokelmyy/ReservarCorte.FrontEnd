import 'package:flutter/material.dart';
import 'package:reservar/api/apiService.dart' as apiService;
import 'package:shared_preferences/shared_preferences.dart';

class ReservarCorte extends StatefulWidget {
  const ReservarCorte({super.key});

  @override
  State<ReservarCorte> createState() => _ReservarCorteState();
}

class _ReservarCorteState extends State<ReservarCorte> {
  DateTime dataSelecionada = DateTime.now();
  TimeOfDay? horaSelecionada;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Reservar Horário'),
      ),
      backgroundColor: Colors.black,
      body: Center(child: _configData()),
    );
  }

  Widget _configData() {
    if (horaSelecionada == null) {
      return _calendario();
    } else {
      return _exibirResultado();
    }
  }

  Widget _calendario() {
    return Theme(
      data: ThemeData.light().copyWith(
        colorScheme: const ColorScheme.light(
          primary: Colors.green,
          surface: Colors.white,
          onSurface: Colors.white,
        ),
      ),
      child: CalendarDatePicker(
        initialDate: dataSelecionada,
        firstDate: DateTime.now(),
        lastDate: DateTime(2030),
        onDateChanged: (DateTime novaData) async {
          setState(() {
            dataSelecionada = novaData;
          });

          final TimeOfDay? time = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );

          if (time != null) {
            setState(() {
              horaSelecionada = time;
            });
          }
        },
      ),
    );
  }

  Widget _exibirResultado() {
    final String dataFormatada =
        "${dataSelecionada.day.toString().padLeft(2, '0')}/${dataSelecionada.month.toString().padLeft(2, '0')}/${dataSelecionada.year}";
    final String horaFormatada = horaSelecionada!.format(context);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Horário Agendado:',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        const SizedBox(height: 20),
        Text(
          'Data: $dataFormatada',
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
        const SizedBox(height: 10),
        Text(
          'Hora: $horaFormatada',
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {
            setState(() {
              horaSelecionada = null;
            });
          },
          child: const Text('Alterar Horário'),
        ),
        SizedBox(height: 40),
        ElevatedButton(
          onPressed: () async {
            try {
              final prefs = await SharedPreferences.getInstance();
              final token = prefs.getString('token');

              if (token == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Erro: Token não encontrado. Faça o login novamente.',
                    ),
                  ),
                );
                return;
              }

              // ignore: unused_local_variable
              final response = await apiService.reservarCorte(
                data: dataFormatada,
                hora: horaFormatada,
                token: token,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Dia e hora reservado com sucesso')),
              );
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Erro ao fazer a reserva: ${e.toString()}'),
                ),
              );
            }
          },
          child: Text("Reservar Corte"),
        ),
      ],
    );
  }
}
