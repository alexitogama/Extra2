import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/audio_item.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('playoor.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE audioitem (
        id $idType,
        assetPath $textType,
        title $textType,
        artist $textType,
        imagePath $textType
      )
    ''');
  }

  // Insertar una canción
  Future<AudioItem> insertAudioItem(AudioItem audioItem) async {
    final db = await instance.database;
    final id = await db.insert('audioitem', audioItem.toMap());
    return audioItem.copyWith(id: id);
  }

  // Obtener todas las canciones
  Future<List<AudioItem>> getAllAudioItems() async {
    final db = await instance.database;
    final result = await db.query('audioitem', orderBy: 'id ASC');
    return result.map((map) => AudioItem.fromMap(map)).toList();
  }

  // Verificar si la tabla tiene datos
  Future<bool> hasAudioItems() async {
    final db = await instance.database;
    final result = await db.query('audioitem', limit: 1);
    return result.isNotEmpty;
  }

  // Cargar canciones iniciales (solo la primera vez)
  Future<void> loadInitialAudioItems() async {
    final hasData = await hasAudioItems();

    if (!hasData) {
      final List<AudioItem> initialAudioList = [
        AudioItem(
          assetPath: "Alejandro.mp3",
          title: "Alejandro",
          artist: "Artista",
          imagePath: "assets/ALEJANDRO.jpg",
        ),
        AudioItem(
          assetPath: "DEVIL_IN_A_NEW_DRESS.mp3",
          title: "Devil in a New Dress",
          artist: "Artista",
          imagePath: "assets/DEVIL_IN_A_NEW_DRESS.jpg",
        ),
        AudioItem(
          assetPath: "Figaro.mp3",
          title: "Figaro",
          artist: "Artista",
          imagePath: "assets/FIGARO.jpg",
        ),
        AudioItem(
          assetPath: "La_Gata_Bajo_La_Lluvia.mp3",
          title: "La Gata Bajo la Lluvia",
          artist: "Artista",
          imagePath: "assets/LA_GATA_BAJO_LA_LLUVIA.jpg",
        ),
        AudioItem(
          assetPath: "Locos.mp3",
          title: "Locos",
          artist: "Artista",
          imagePath: "assets/LOCOS.jpg",
        ),
        AudioItem(
          assetPath: "No_Church_in_the_Wild.mp3",
          title: "No Church in the Wild",
          artist: "Artista",
          imagePath: "assets/NO_CHURCH_IN_THE_WILD.jpg",
        ),
        AudioItem(
          assetPath: "Soy_Vagabundo.mp3",
          title: "Soy Vagabundo",
          artist: "Artista",
          imagePath: "assets/SOY_VAGABUNDO.jpg",
        ),
        AudioItem(
          assetPath: "Without_Me.mp3",
          title: "Without Me",
          artist: "Artista",
          imagePath: "assets/WITHOUT_ME.jpg",
        ),
      ];

      for (var audioItem in initialAudioList) {
        await insertAudioItem(audioItem);
      }
    }
  }

  // Actualizar una canción
  Future<int> updateAudioItem(AudioItem audioItem) async {
    final db = await instance.database;
    return db.update(
      'audioitem',
      audioItem.toMap(),
      where: 'id = ?',
      whereArgs: [audioItem.id],
    );
  }

  // Eliminar una canción
  Future<int> deleteAudioItem(int id) async {
    final db = await instance.database;
    return db.delete(
      'audioitem',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Cerrar la base de datos
  Future<void> close() async {
    final db = await instance.database;
    await db.close();
  }
}