import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io' as io;
import 'package:path/path.dart';

import 'DB_Models.dart';



class DBHelper {
  static Database? _db ;

  Future<Database?>  get db async{
    if(_db != null){
      return _db;
    }
    _db = await initDatabase();
    return _db;
  }
  initDatabase()async{
    io.Directory documentDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentDirectory.path, 'ignite_coaching_centre_116521.db');
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }
  _onCreate (Database db, int version)async{
    await db.execute(
      "CREATE TABLE message (id INTEGER PRIMARY KEY AUTOINCREMENT, "
          "title TEXT NOT NULL, "
          "body TEXT NOT NULL, "
          "date TEXT NOT NULL, "
          "read TEXT NOT NULL, "
          "time TEXT NOT NULL, "
          "description TEXT NOT NULL)  ",
    );


  }

  Future<MessageModel> insert(MessageModel messageModel)async{
    var dbClient = await db;
    await dbClient!.insert("message", messageModel.toMap());
    return messageModel ;
  }
  Future<List<MessageModel>> getMessageList () async{
    var dbClient = await db;
    final List<Map<String, Object?>> queryResult = await dbClient!.query("message");

    return queryResult.map((e) => MessageModel.fromMap(e)).toList();
  }
  Future<int>delete(int id)async{
    var dbClient = await db;
    return await dbClient!.delete("message", where:'id = ?', whereArgs: [id]);
  }

  Future<int>update(MessageModel messageModel)async{
    var dbClient = await db;
    return await dbClient!.update("message",
        messageModel.toMap(),
        where:'id = ?',
        whereArgs: [messageModel.id]);
  }
  /*Future<EmailModel> insert_email(EmailModel emailModel)async{
    var dbClient = await db;
    await dbClient!.insert('email', emailModel.toMap());
    return emailModel ;
  }
  Future<int>update_email(EmailModel emailModel)async{
    var dbClient = await db;
    return await dbClient!.update('email',
        emailModel.toMap(),
        where:'id = ?',
        whereArgs: [emailModel.id]);
  }
  Future<List<EmailModel>> getEmailList () async{
    var dbClient = await db;
    final List<Map<String, Object?>> queryResult = await dbClient!.query('email');
    return queryResult.map((e) => EmailModel.fromMap(e)).toList();
  }*/

}