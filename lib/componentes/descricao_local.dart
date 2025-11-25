import 'package:flutter/material.dart';
import 'package:myapp/temas/cores.dart';

class DescricaoLocal extends StatelessWidget {
  const DescricaoLocal({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Coeurdes Alpes',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Cores.preto,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Show map',
                  style: TextStyle(
                    fontSize: 16,
                    color: Cores.azul,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Icon(
                Icons.star,
                color: Cores.amarelo,
                size: 20,
              ),
              SizedBox(width: 4),
              Text(
                '4.5',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Cores.preto,
                ),
              ),
              SizedBox(width: 4),
              Text(
                '(355 Reviews)',
                style: TextStyle(
                  fontSize: 16,
                  color: Cores.cinzaMedio,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Aspen is as close as one can get to a storybook alpine town in America. The choose-your-own-adventure possibilities—skiing, hiking, dining shopping and ....',
            style: TextStyle(
              fontSize: 16,
              color: Cores.cinzaEscuro,
              height: 1.5,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Read more',
              style: TextStyle(
                fontSize: 16,
                color: Cores.azul,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
