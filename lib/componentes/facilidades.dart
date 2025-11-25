import 'package:flutter/material.dart';
import 'package:myapp/componentes/card_facilidade.dart';
import 'package:myapp/temas/cores.dart';

class Facilidades extends StatelessWidget {
  const Facilidades({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Facilities',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Cores.preto,
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardFacilidade(icone: Icons.wifi, texto: 'Wifi'),
              CardFacilidade(icone: Icons.restaurant, texto: 'Dinner'),
              CardFacilidade(icone: Icons.bathtub, texto: 'Tub'),
              CardFacilidade(icone: Icons.waves, texto: 'Pool'),
            ],
          ),
        ],
      ),
    );
  }
}
