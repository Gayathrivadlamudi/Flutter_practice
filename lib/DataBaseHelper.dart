import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class DBHelper{
    //Intlizing the database
    Future<Database> init() async{
      //this line tells the sqllite to use database file app.db 
      String path=join(await getDatabasesPath(),'app.db');
      //getDatabasePath() means this is a funtion in sqflite funtion .//it returns the folder path where databses are stored in device
      //app.db sqllite will create the path 
      //join means it will combine the databases path and 
        return await openDatabase(path,
                   version: 1,
                   onCreate: (db,version)async{
                            await db.execute(
                              'create table students(id integer primary key autoincrement ,email text unique,password text)'
                            );
                   });
    }
    //insertStudents
    Future<void> insertStudents(String email,String password) async{
      final db=await init();
      await db.insert('students', {'email':email,'password':password});
    }
    //getStudents
    //here we kept key as string and value should be dynamic because there might be a chance the values for keys might be diffrent
    Future<List<Map<String,dynamic>>> getStudents() async{
      final db=await init();
      return await db.query('students');
    }
}