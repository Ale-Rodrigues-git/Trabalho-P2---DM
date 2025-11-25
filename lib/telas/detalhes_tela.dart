import 'package:flutter/material.dart';
import 'package:myapp/dao/reserva_dao.dart';
import 'package:myapp/modelos/hospedagem.dart';

// Tela que exibe os detalhes de uma hospedagem específica.
class DetalhesTela extends StatelessWidget {
  final Hospedagem hospedagem;
  final ReservaDAO _reservaDAO = ReservaDAO();

  DetalhesTela({super.key, required this.hospedagem});

  // Salva a hospedagem atual no banco de dados local como uma reserva.
  void _reservar(BuildContext context) async {
    try {
      await _reservaDAO.salvarReserva(hospedagem);
      // Exibe uma mensagem de sucesso após salvar.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reserva efetuada com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      // Exibe uma mensagem de erro se ocorrer um problema ao salvar.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao salvar reserva: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // CustomScrollView permite criar efeitos de rolagem avançados, como a barra de app que encolhe.
      body: CustomScrollView(
        slivers: <Widget>[
          // A barra de app que se expande e encolhe conforme o usuário rola a tela.
          SliverAppBar(
            expandedHeight: 300.0,
            pinned: true, // Mantém a barra de app visível no topo.
            flexibleSpace: FlexibleSpaceBar(
              // O widget Hero faz a animação da imagem da tela anterior para esta.
              // A tag deve ser a mesma usada na tela do catálogo.
              background: Hero(
                tag: 'hospedagem-imagem-${hospedagem.id}',
                child: Image.network(
                  hospedagem.urlImagem,
                  fit: BoxFit.cover,
                  // Mostra um ícone de erro se a imagem não puder ser carregada.
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.broken_image, size: 150, color: Colors.grey);
                  },
                ),
              ),
            ),
          ),
          // Conteúdo principal da tela de detalhes.
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        hospedagem.titulo,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    // Ícone para adicionar aos favoritos (salvar reserva).
                    IconButton(
                      icon: const Icon(Icons.favorite_border, color: Colors.red, size: 30),
                      onPressed: () => _reservar(context),
                      tooltip: 'Salvar Reserva',
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_pin, color: Colors.grey, size: 18),
                    const SizedBox(width: 8),
                    Text(hospedagem.local, style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Descrição', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(hospedagem.descricao, style: const TextStyle(fontSize: 16, height: 1.5)),
                const SizedBox(height: 24),
                const Text('Facilidades', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                // Exibe as facilidades como uma lista de chips.
                Wrap(
                  spacing: 8.0,
                  runSpacing: 4.0,
                  children: hospedagem.facilidades.map((facilidade) {
                    return Chip(
                      label: Text(facilidade),
                      avatar: const Icon(Icons.check_circle_outline, color: Colors.green),
                      backgroundColor: Colors.grey[200],
                    );
                  }).toList(),
                ),
              ]),
            ),
          ),
        ],
      ),
      // Barra inferior que exibe o preço e o botão de reserva principal.
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Preço por noite', style: TextStyle(color: Colors.grey)),
                  Text(
                    'R\$ ${hospedagem.precoPorNoite.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () => _reservar(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Reservar Agora', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}