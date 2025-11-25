import 'package:flutter/material.dart';
import 'package:myapp/componentes/cabecalho_imagem.dart';
import 'package:myapp/componentes/descricao_local.dart';
import 'package:myapp/componentes/facilidades.dart';
import 'package:myapp/componentes/rodape_preco.dart';

// Tela que exibe os detalhes de uma hospedagem, compondo a UI a partir de vários widgets menores.
// Esta tela é um `StatelessWidget`, o que significa que ela própria não gerencia estado.
class TelaHospedagem extends StatelessWidget {
  const TelaHospedagem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // `SingleChildScrollView` garante que o conteúdo da tela possa ser rolado
      // se não couber na altura do dispositivo, evitando overflow de pixels.
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Componente para o cabeçalho, que exibe a imagem principal da hospedagem.
            const CabecalhoImagem(),
            const SizedBox(height: 16), // Espaçamento vertical entre os componentes.

            // Componente para exibir a descrição, o título e a localização da hospedagem.
            const DescricaoLocal(),
            const SizedBox(height: 16), // Espaçamento.

            // Componente que mostra a lista de facilidades ou comodidades oferecidas.
            const Facilidades(),
            const SizedBox(height: 16), // Espaçamento.

            // Componente de rodapé que exibe o preço e o botão de ação (ex: "Reservar").
            const RodapePreco(),
          ],
        ),
      ),
    );
  }
}
