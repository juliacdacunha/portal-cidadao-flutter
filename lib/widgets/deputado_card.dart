import 'package:flutter/material.dart';
import '../models/deputado.dart';

class DeputadoCard extends StatelessWidget {
  final Deputado deputado;
  final VoidCallback onTap;

  const DeputadoCard({super.key, required this.deputado, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: deputado.urlFoto.isNotEmpty ? NetworkImage(deputado.urlFoto) : null,
          child: deputado.urlFoto.isEmpty ? const Icon(Icons.person) : null,
        ),
        title: Text(deputado.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${deputado.siglaPartido} - ${deputado.siglaUf}'),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}