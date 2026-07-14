import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/home/product_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cart.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getApplicationDocumentsDirectory();
    final path = join(dbPath.path, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    await db.execute('''
CREATE TABLE cart (
  _id $idType,
  id $integerType,
  title $textType,
  description $textType,
  price $realType,
  category $textType,
  thumbnail $textType
  )
''');
  }

  Future<void> insertCartItem(Product product) async {
    final db = await instance.database;
    await db.insert(
      'cart',
      {
        'id': product.id,
        'title': product.title,
        'description': product.description,
        'price': product.price,
        'category': product.category,
        'thumbnail': product.thumbnail,
      },
    );
  }

  Future<List<Product>> getCartItems() async {
    final db = await instance.database;
    final result = await db.query('cart');

    return result.map((json) => Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: json['price'] as double,
      category: json['category'] as String,
      thumbnail: json['thumbnail'] as String,
    )).toList();
  }

  Future<void> deleteCartItemByProductId(int productId) async {
    final db = await instance.database;
    final result = await db.query('cart', where: 'id = ?', whereArgs: [productId], limit: 1);
    if (result.isNotEmpty) {
      final dbId = result.first['_id'] as int;
      await db.delete('cart', where: '_id = ?', whereArgs: [dbId]);
    }
  }

  Future<void> clearCart() async {
    final db = await instance.database;
    await db.delete('cart');
  }
}
