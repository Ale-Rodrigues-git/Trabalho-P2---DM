
import 'package:flutter/material.dart';
import 'package:myapp/temas/cores.dart';

class CardFacilidade extends StatelessWidget {
  final IconData icone;
  final String texto;

  const CardFacilidade({super.key, required this.icone, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Cores.cinzaClaro,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            icone,
            color: Cores.cinzaMedio,
            size: 30,
          ),
          const SizedBox(height: 8),
          Text(
            texto,
            style: const TextStyle(
              fontSize: 14,
              color: Cores.cinzaEscuro,
            ),
          ),
        ],
      ),
    );
  }
}
