//DataBase Helper class
//Actually our app needs to store the data and database will do that but our app cannot directly communicate with database so we need database helper
//what it does is
//1)Open the database
//2)Create tables
//3)Insert data
//4)Read data
//And important thing sqflite will not work on chrome we need to connect it with mobile then only it will work

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'DataBaseHelper.dart';
import 'FirstTab.dart';
void main(){
    runApp(MaterialApp(home: DataBase(),));
}
class DataBase extends StatefulWidget{
    const DataBase({super.key});
    @override
    _DataBaseState createState()=>_DataBaseState();
}
class _DataBaseState extends State<DataBase>{
    DBHelper dbh=DBHelper();
    List<Map<String,dynamic>> students1=[];
    TextEditingController emailController=TextEditingController();
    TextEditingController passController=TextEditingController();
    final _formKey=GlobalKey<FormState>();
    @override
    Widget build(BuildContext context){
        return Scaffold(appBar: AppBar(title: Center(child: Text("Connecting DB and app"),),),
        body: Column(
            children: [
                   Form(
            key: _formKey,
            child:Container(
                height: 400,
                width: 400,
                margin: EdgeInsets.all(23),
                decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 16, 54, 86)
                ),
                child: Column(
                children: [
                    TextFormField(
                            controller: emailController,
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                                labelText: "Email",
                                hintText: "Enter email",
                                contentPadding: EdgeInsets.all(14),
                                labelStyle: TextStyle(color: Colors.white),
                                hintStyle: TextStyle(color: Colors.white),
                            ),
                    ),
                    TextFormField(
                        controller: passController,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                            labelText: "Password",
                            contentPadding: EdgeInsets.all(14),
                            hintText: "Enter password",
                            
                            labelStyle: TextStyle(color: Colors.white,),
                            hintStyle: TextStyle(color: Colors.white),
                        ),
                    ),
                    SizedBox(height: 23,),
                    Row( 
                        children: [
                            Padding(padding: EdgeInsets.only(left:14,right: 14),
                            child:      
                                ElevatedButton(onPressed: (){
                                            print("signup");
                                            addStudent();
                                        }, child:Center(child: Text("signUp"),))),
                                ElevatedButton(onPressed: (){
                                        String email=emailController.text;
                                        String pass=passController.text;
                                        bool found=students1.any((student)=>student['email']==email && student['password']==pass);
                                        if(found){
                                            Get.to(()=>FirstScreen());
                                        }
                                        print("logined");
                                }, child: Center(child: Text("Login"),))
                                ],
                    ),
                ],
            ),
            )
        ),
            SizedBox(height: 32,),
            Expanded(child: ListView.builder(
                itemCount: students1.length,
                itemBuilder: (context,index){
                    return ListTile(
                        title: Center(child: Text(students1[index]['email']),
                        ),
                        subtitle: Center(child: Text(students1[index]['password']),),
                    );
                },
            ))
            ],
        )
        
        
        );
    }
    void addStudent(){
            String email=emailController.text;
            String pass=passController.text;
            // dbh.insertStudents(email,pass);
            // dbh.getStudents();
            //for above two insertStudents will take time to execute and if it takes long time then it will execute getStudents() without inserting and this will show empty values so we need to use then()
            dbh.insertStudents(email, pass).then((_){//_ this indicates we dont care about these arguments
               print("inserting..");
                fetchStudents();     
            }
            );

    }
    void fetchStudents(){
        dbh.getStudents().then((data){//here data is a list returned by getstudents
            setState(() {
              students1=data;
            });
        });
    }
}