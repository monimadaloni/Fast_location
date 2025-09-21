import 'package:fast_location/src/modules/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = HomeController();
  final _cepController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FastLocation')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cepController,
              decoration: const InputDecoration(labelText: 'Digite o CEP'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _controller.getAddress(_cepController.text);
              },
              child: const Text('Buscar Endereço'),
            ),
            const SizedBox(height: 16),
            Observer(
              builder: (_) {
                if (_controller.isLoading) {
                  return const CircularProgressIndicator();
                } else if (_controller.address != null) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CEP: ${_controller.address!.cep}'),
                          Text(
                              'Logradouro: ${_controller.address!.logradouro}'),
                          Text('Bairro: ${_controller.address!.bairro}'),
                          Text(
                              'Localidade: ${_controller.address!.localidade} - ${_controller.address!.uf}'),
                        ],
                      ),
                    ),
                  );
                } else {
                  return const Text('Nenhum endereço encontrado.');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
