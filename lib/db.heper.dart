//import 'package:uuid/uuid.dart';
//import 'package:path_provider/path_provider.dart';
//import 'package:flutter/widgets.dart';
import 'package:sqflite/sqflite.dart';
//import 'package:provider/provider.dart';

class DBHeper{
 
  static const todo='todo';
  static Future<Database> database()async{
    final dbPath= await getDatabasesPath();
    final path=(dbPath,"todo.db");

  /*  final dbPath=await getDatabasesPath();
       final  Path= join(dbPath,'todo.db');*/


    return await openDatabase(path as String,
      onCreate: (db, version) {
        db.execute("CREATE TABLE IF NOT EXISTE $todo(id TEXT PRIMARY KEY,"
            "title TEXT,"
            "description TEXT"
            "date TEXT"
            " )");
      },
      version: 1,
    );
  }
  static Future<List<Map<String,dynamic>>>selectAll(String table) async{
    final db=await DBHeper.database();
    return db.query(table, where: 'title=?',whereArgs:['test'] );

    //return db.rawQuery("SELECT * FROM $todo");
  }
  static Future insert(String table,Map<String,Object>data)async{
    final db=await DBHeper.database();
    return db.insert(table, data,conflictAlgorithm: ConflictAlgorithm.replace);

}
static Future update(String tableName,String ColumName,String value,String id) async{
    final db=await DBHeper.database();
    return db.update(tableName,{'$ColumName':value},
    where: 'id=?',
    whereArgs: [id],);

  }
  static Future deleteid(String tableName,String ColumName,String id) async{
    final db=await DBHeper.database();
    return db.delete(tableName,where:'$ColumName=?',
    whereArgs: [id]);
  }
  static deleteTable(String tableNam)async{
    final db = await DBHeper.database();
    return db.rawQuery('DELETE FROM ${tableNam}');
  }
}