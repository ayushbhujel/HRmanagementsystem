  import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
  import 'package:sqflite/sqlite_api.dart';
  import 'package:path_provider/path_provider.dart';
  import 'package:path/path.dart';
  import 'dart:io';

  class dbhelper {

    dbhelper._();

    static final dbhelper getinstance = dbhelper._();
    Database? myDB;


     Future<Database?> getDB() async{
       myDB = myDB ?? await openDB();
       return myDB!;
     }

      Future<Database> openDB() async {
      Directory dirPath;
      dirPath = await getApplicationDocumentsDirectory();
      String dbPath = join(dirPath.path,"Local.db");

      return await openDatabase(dbPath, onCreate: (db,version){
      db.execute("create table hr ( ID integer primary key autoincrement, Name Text, Post Text, Time Text, Enter_time Text  )");

      },
        version: 1

      );


     }
/// insert
     Future<bool> addnotes ({required String name ,required String post }) async{
       var db = await getDB();
      int result = await db!.insert('hr',
       {
       'Name' : name,
       'Post' : post
       }
       );
       return result>0 ;

     }

     /// Fetch Data from Database
Future<List<Map<String , dynamic>>?> getnotes () async{
       var db = await getDB();

       List<Map<String, Object?>>? mdata =  await db?.query('hr' );
       return mdata;

 }

 Future<bool> updateNote ({required String name, required String post, required int id }) async{
   var db = await getDB();
    int roowseffected = await db!.update('hr', {
     'Name' : name,
     'Post' : post
   },
    where: 'ID = $id'
    );
return roowseffected>0;
 }

 Future<bool> deleteNote ({required int id}) async{
       var db = await getDB();

       int roweffected = await db!.delete('hr',
           where: 'ID = $id' );

       return roweffected>0;


 }


  }