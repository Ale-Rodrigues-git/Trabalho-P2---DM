import 'package:myapp/modelos/hospedagem.dart';
import 'package:myapp/servicos/database_service.dart';

class ReservaDAO {
  final dbService = DatabaseService.instance;

  // Insere uma nova reserva no banco de dados
  Future<int> salvarReserva(Hospedagem hospedagem) async {
    final db = await dbService.database;
    return await db.insert('reservas', {
      'hospedagemId': hospedagem.id,
      'titulo': hospedagem.titulo,
      'local': hospedagem.local,
      'precoPorNoite': hospedagem.precoPorNoite,
      'urlImagem': hospedagem.urlImagem,
    });
  }

  // Retorna uma lista de todas as reservas salvas
  Future<List<Hospedagem>> getReservas() async {
    final db = await dbService.database;
    final List<Map<String, dynamic>> maps = await db.query('reservas');

    return List.generate(maps.length, (i) {
      return Hospedagem(
        id: maps[i]['hospedagemId'],
        titulo: maps[i]['titulo'],
        local: maps[i]['local'],
        precoPorNoite: maps[i]['precoPorNoite'],
        urlImagem: maps[i]['urlImagem'],
        descricao: 'Descrição não disponível no modo offline.',
        facilidades: [],
      );
    });
  }
}
