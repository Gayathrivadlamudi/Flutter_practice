import 'package:http/http.dart'as http;
import 'dart:convert';//this is used to convert the json object which we fetched from the server to map or string for this we need to import it
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp( home:http1()));
} 
//first we create a class which will help us to get dart object
class Album{
  final int userId;
  final int id;
  final String title;
  //this is normal constructor if you have any doubt refer HTTP,DIO file
  const Album({required this.userId,required this.id,required this.title});
  //factory -> of Named constructor this is for converting json string into dart object 
  factory Album.fromJson(Map<String,dynamic> json){
    //we are returning the album object
    return Album(userId: json['userId']??0, id:json['id']??0,title:json['title']??"0");
  }
} 
//here we call http request for get
//future means this is like promise which will give result after some time by using async we can use await
Future<Album> fetchAlbum() async{
  final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/albums/1"));
  if(response.statusCode==200){
    //jsonDecode means converting json string into map
     final map=jsonDecode(response.body) as Map<String,dynamic>;
      return Album.fromJson(map);
  }
  else{
    throw Exception("Failed to load album(code: ${response.statusCode})");
  }
}
class http1 extends StatefulWidget {
  const http1({super.key});
   @override
  _http1State createState()=>_http1State();
}
class _http1State extends State<http1>{
  late Future<Album> futureAlbum;
  @override
  void initState(){
    super.initState();
    futureAlbum=fetchAlbum();
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("this is about  http request"),),),
    body: Center(
      child: FutureBuilder<Album>(future:futureAlbum , builder:(context,snapshot){
        if(snapshot.hasData){
          return Text("album title is ${snapshot.data!.title}",style: TextStyle(fontSize: 24),);
        }
        else if (snapshot.hasError){
          return Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Error ${snapshot.error}",style: TextStyle(fontSize: 24)  ,),
              SizedBox(height: 14,),
              ElevatedButton(onPressed: (){
                setState(() {
                  futureAlbum=fetchAlbum();
                });
              }, child: Text("Retry")),
            ],
          )
          ;
        }
  return CircularProgressIndicator();
      }),
    ),
   
    );
  }
}
