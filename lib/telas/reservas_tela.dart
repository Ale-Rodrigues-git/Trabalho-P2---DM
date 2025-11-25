import 'package:flutter/material.dart';
import 'package:myapp/dao/reserva_dao.dart';
import 'package:myapp/modelos/hospedagem.dart';

// Tela que exibe a lista de hospedagens que o usuário salvou como reserva.
class ReservasTela extends StatefulWidget {
  const ReservasTela({super.key});

  @override
  _ReservasTelaState createState() => _ReservasTelaState();
}

class _ReservasTelaState extends State<ReservasTela> {
  final ReservaDAO _reservaDAO = ReservaDAO();
  // Future para armazenar a lista de reservas que será buscada no banco de dados local.
  late Future<List<Hospedagem>> _reservas;

  @override
  void initState() {
    super.initState();
    // Carrega as reservas salvas assim que a tela é iniciada.
    _carregarReservas();
  }

  // Busca as reservas do banco de dados e atualiza o estado da tela.
  void _carregarReservas() {
    setState(() {
      _reservas = _reservaDAO.getReservas();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Reservas'),
      ),
      // Usa FutureBuilder para construir a UI com base no estado da busca no banco de dados.
      body: FutureBuilder<List<Hospedagem>>(
        future: _reservas,
        builder: (context, snapshot) {
          // Exibe um indicador de progresso enquanto os dados estão sendo carregados.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          // Exibe uma mensagem de erro se a busca falhar.
          else if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar reservas: ${snapshot.error}'));
          } 
          // Se não houver reservas, exibe uma mensagem amigável ao usuário.
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bed_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Você ainda não fez nenhuma reserva.', style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          }

          // Se as reservas foram carregadas com sucesso, constrói a lista.
          final reservas = snapshot.data!;

          return ListView.builder(
            itemCount: reservas.length,
            itemBuilder: (context, index) {
              final reserva = reservas[index];
              // Cada item da lista é um Card que mostra os detalhes básicos da reserva.
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: Image.network(reserva.urlImagem, width: 70, height: 70, fit: BoxFit.cover),
                  title: Text(reserva.titulo),
                  subtitle: Text(reserva.local),
                  trailing: Text('R\$${reserva.precoPorNoite.toStringAsFixed(2)}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
