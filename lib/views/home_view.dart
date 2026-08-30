import 'package:flutter/material.dart';
import '../models/deputado.dart';
import '../services/api_service.dart';
import '../widgets/deputado_card.dart';
import 'detalhes_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late Future<List<Deputado>> _futureDeputados;
  String selectedUf = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _futureDeputados = ApiService.fetchDeputados(uf: selectedUf);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portal Cidadão'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Filtrar por UF (Ex: SC, SP, RJ)',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
              onSubmitted: (val) {
                selectedUf = val.toUpperCase().trim();
                _loadData();
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Deputado>>(
              future: _futureDeputados,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Erro: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Nenhum parlamentar encontrado.'));
                }

                final deputados = snapshot.data!;
                return ListView.builder(
                  itemCount: deputados.length,
                  itemBuilder: (context, index) {
                    final dep = deputados[index];
                    return DeputadoCard(
                      deputado: dep,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetalhesView(deputado: dep),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}