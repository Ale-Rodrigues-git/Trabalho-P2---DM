import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/modelos/hospedagem.dart';

// Serviço para interagir com a API da Pexels e buscar imagens de hospedagens.
class ApiService {
  // Chave de API para autenticação na Pexels. Substitua pela sua chave, se necessário.
  final String _apiKey = 'E9yTAWaR6woFH6rtdFQaZoGPSS0hLwGgxX6rY1QRVc9arLc0KxRon3gZ';
  final String _baseUrl = 'https://api.pexels.com/v1/';

  // Busca uma lista de hospedagens com base em uma consulta de imagens.
  Future<List<Hospedagem>> getHospedagens() async {
    final response = await http.get(
      Uri.parse('${_baseUrl}search?query=accommodation&per_page=15'),
      headers: {'Authorization': _apiKey},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> photos = data['photos'];

      // Mapeia a resposta da API para uma lista de objetos Hospedagem.
      return photos.map((photo) {
        return Hospedagem(
          id: photo['id'].toString(),
          titulo: 'Hospedagem por ${photo['photographer']}',
          // A API da Pexels não fornece dados de localização. 
          local: 'Localização Indisponível',
          // Simula um preço com base na altura da imagem para dar variedade.
          precoPorNoite: (photo['height'] / 10).toDouble(),
          urlImagem: photo['src']['large'],
          descricao: photo['alt'] ?? 'Descrição não disponível.',
          // Simula uma lista de facilidades.
          facilidades: ['Wi-Fi', 'Vista Incrível', 'Fotografia de ${photo['photographer']}'],
        );
      }).toList();
    } else {
      // Lança uma exceção se a API retornar um erro.
      throw Exception('Falha ao carregar hospedagens da API da Pexels');
    }
  }

  // Busca os detalhes de uma hospedagem específica pelo seu ID.
  Future<Hospedagem> getHospedagemDetalhes(String id) async {
    final response = await http.get(
      Uri.parse('${_baseUrl}photos/$id'),
      headers: {'Authorization': _apiKey},
    );

    if (response.statusCode == 200) {
      final photo = json.decode(response.body);
      // Retorna um objeto Hospedagem com detalhes e uma imagem em maior resolução.
      return Hospedagem(
        id: photo['id'].toString(),
        titulo: 'Hospedagem por ${photo['photographer']}',
        local: 'Localização Indisponível',
        precoPorNoite: (photo['height'] / 10).toDouble(),
        // Usa uma imagem com resolução maior para a tela de detalhes.
        urlImagem: photo['src']['large2x'],
        descricao: photo['alt'] ?? 'Descrição não disponível.',
        // Adiciona mais facilidades simuladas para a tela de detalhes.
        facilidades: ['Wi-Fi', 'Vista Incrível', 'Fotografia de ${photo['photographer']}', 'Cozinha', 'Estacionamento'],
      );
    } else {
      throw Exception('Falha ao carregar detalhes da hospedagem');
    }
  }
}
