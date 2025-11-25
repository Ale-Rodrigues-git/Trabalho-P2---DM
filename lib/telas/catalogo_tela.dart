import 'package:flutter/material.dart';
import 'package:myapp/modelos/hospedagem.dart';
import 'package:myapp/servicos/api_service.dart';
import 'package:myapp/telas/detalhes_tela.dart';
import 'package:myapp/telas/reservas_tela.dart';

// Tela principal que exibe o catálogo de hospedagens disponíveis.
class CatalogoTela extends StatefulWidget {
  const CatalogoTela({super.key});

  @override
  _CatalogoTelaState createState() => _CatalogoTelaState();
}

class _CatalogoTelaState extends State<CatalogoTela> {
  final ApiService _apiService = ApiService();
  // Future para armazenar a lista de hospedagens que será buscada na API.
  late Future<List<Hospedagem>> _hospedagens;

  @override
  void initState() {
    super.initState();
    // Inicia a busca pelas hospedagens assim que a tela é carregada.
    _hospedagens = _apiService.getHospedagens();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Hospedagens'),
        actions: [
          // Botão que leva para a tela de reservas do usuário.
          IconButton(
            icon: const Icon(Icons.bookmark_border),
            tooltip: 'Minhas Reservas',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReservasTela()),
              );
            },
          ),
        ],
      ),
      // Usa FutureBuilder para construir a UI com base no estado da busca de dados.
      body: FutureBuilder<List<Hospedagem>>(
        future: _hospedagens,
        builder: (context, snapshot) {
          // Exibe um indicador de progresso enquanto os dados estão sendo carregados.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          // Exibe uma mensagem de erro se a busca falhar.
          else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Erro ao carregar hospedagens: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          } 
          // Exibe uma mensagem se não houver dados para mostrar.
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhuma hospedagem encontrada'));
          }

          // Se os dados foram carregados com sucesso, constrói a lista.
          final hospedagens = snapshot.data!;

          return ListView.builder(
            itemCount: hospedagens.length,
            itemBuilder: (context, index) {
              final hospedagem = hospedagens[index];
              // Cada item da lista é um card clicável que leva à tela de detalhes.
              return Card(
                margin: const EdgeInsets.all(8.0),
                clipBehavior: Clip.antiAlias,
                elevation: 5,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetalhesTela(hospedagem: hospedagem),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // O widget Hero cria uma animação de transição suave da imagem para a próxima tela.
                      Hero(
                        tag: 'hospedagem-imagem-${hospedagem.id}',
                        child: Image.network(
                          hospedagem.urlImagem,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          // Mostra um indicador de carregamento para a imagem.
                          loadingBuilder: (context, child, progress) {
                            return progress == null ? child : const Center(child: CircularProgressIndicator());
                          },
                          // Mostra um ícone de erro se a imagem não puder ser carregada.
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image, size: 100, color: Colors.grey);
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(hospedagem.titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(hospedagem.local, style: TextStyle(color: Colors.grey[600])),
                            const SizedBox(height: 8),
                            Text('R\$ ${hospedagem.precoPorNoite.toStringAsFixed(2)} / noite', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
