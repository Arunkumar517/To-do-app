import 'package:new_to_do/ToDo-DataBase/todo_db02.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ToDo_DB {
  static const _dbName ='To-Do_DB.db';
  static const _tableName='DB-TAble.db';

  static Future<Database>DB()async{
    final DataBase =openDatabase(
      join(await getDatabasesPath(),_dbName),
      onCreate: (db,version){
        return db.execute('''CREATE TABLE $_tableName(id INTEGER PRIMARY KEY AUTOINCREMENT,Task_Name TEXT,)
        Date TEXT,Start_Time TEXT,End_Time TEXT,Repeat TEXT,Category
        '''
        );
      },
      version: 1,
    );
    return DataBase;
  }

  //Create Datas.
  static insert({required Data_DB Data_DB})async{
    final db =await DB();
    await db.insert(_tableName,Data_DB.tomap(),
    conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
//Get Datas.
  static getdata({required Data_DB Data_Db})async{
    var dbget =await DB();
    return await dbget?.query(_tableName);
    // await dbget.
  }
//Get Single Id.
  static getSingle_Id({required Data_DB Single_id})async{
    var single_Id=await DB();
    return await single_Id?.query(_tableName,where: 'id=?',whereArgs: [single_Id]);
  }

//Update Datas.
static Update_Db({required Data_DB Update_db})async{
    var Update=await DB();
    return await Update.query(_tableName);
}

//Delete Datas.
static Del_Db({required Data_DB Del_Db})async{
    var Delete_Db=await DB();
    return await Delete_Db?.rawDelete("Delete from $_tableName were id=$Data_DB");
}
}