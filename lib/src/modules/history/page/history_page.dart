import 'package:fast_location/src/modules/history/controller/history_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final _controller = HistoryController();

  @override
  void initState() {
    super.initState();
    _controller.loadHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Consultas')),
      body: Observer(
        builder: (_) {
          if (_controller.history.isEmpty) {
            return const Center(child: Text('Nenhum histórico encontrado.'));
          }
          return ListView.builder(
            itemCount: _controller.history.length,
            itemBuilder: (context, index) {
              final address = _controller.history[index];
              return Card(
                child: ListTile(
                  title: Text('${address.logradouro}'),
                  subtitle: Text('${address.localidade} - ${address.uf}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
