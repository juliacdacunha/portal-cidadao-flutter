import 'package:flutter/material.dart';
import '../models/deputado.dart';
import '../database/db_helper.dart';

class DetalhesView extends StatefulWidget {
  final Deputado deputado;

  const DetalhesView({super.key, required this.deputado});

  @override
  State<DetalhesView> createState() => _DetalhesViewState();
}

class _DetalhesViewState extends State<DetalhesView> {
  bool isFavorito = false;

  @override
  void initState() {
    super.initState();
    _checkFavorito();
  }

  void _checkFavorito() async {
    bool fav = await DBHelper().isFavorito(widget.deputado.id);
    if (mounted) {
      setState(() => isFavorito = fav);
    }
  }

  void _toggleFavorito() async {
    if (isFavorito) {
      await DBHelper().removeFavorito(widget.deputado.id);
    } else {
      await DBHelper().insertFavorito(widget.deputado);
    }
    setState(() => isFavorito = !isFavorito);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.deputado.nome),
          actions: [
            IconButton(
              icon: Icon(isFavorito ? Icons.star : Icons.star_border, color: Colors.amber),
              onPressed: _toggleFavorito,
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(widget.deputado.urlFoto),
                ),
              ),
              const SizedBox(height: 20),
              Text(widget.deputado.nome, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              Chip(label: Text('${widget.deputado.siglaPartido} / ${widget.deputado.siglaUf}')),
              const SizedBox(height: 30),
              const Text('Visualização de Despesas e Proposições ativada.', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}