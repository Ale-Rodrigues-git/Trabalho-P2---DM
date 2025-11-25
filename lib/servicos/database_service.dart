import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// Serviço para gerenciar o banco de dados local SQFLite.
class DatabaseService {
  static const String _databaseName = 'hospedagem.db';
  static const int _databaseVersion = 1;

  // Construtor privado para implementar o padrão Singleton.
  DatabaseService._privateConstructor();
  // A única instância da classe DatabaseService.
  static final DatabaseService instance = DatabaseService._privateConstructor();

  // Referência única para o banco de dados em todo o aplicativo para evitar acessos múltiplos.
  static Database? _database;
  // Getter para o banco de dados. Se já estiver inicializado, retorna a instância existente.
  // Caso contrário, inicializa o banco de dados pela primeira vez.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Inicializa o banco de dados. Define o caminho e abre a conexão.
  // Se o banco não existir, o método `onCreate` será chamado.
  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(path, version: _databaseVersion, onCreate: _onCreate);
  }

  // Chamado quando o banco de dados é criado pela primeira vez.
  // Cria a tabela `reservas` para armazenar as hospedagens salvas.
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE reservas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        hospedagemId TEXT NOT NULL,
        titulo TEXT NOT NULL,
        local TEXT NOT NULL,
        precoPorNoite REAL NOT NULL,
        urlImagem TEXT NOT NULL
      )
      ''');
  }
}
