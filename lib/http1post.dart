//we want to send the data to server so create a new album by sending its title
//so now data will be dart object we need to convert it into JSON String send this in request body
//i.e create a dart object(Albumnpost)
//convert the object into map by using jsconEncode()
//send it in the body of http.post() request
//After that the server will send a response of json format where it sends an id also indicating the request is completed sucessfully

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;//this is to make requests
void main(){
  runApp(MaterialApp(home:http1post()));
}
class http1post extends StatefulWidget{
  const http1post({super.key});
  _http1postState createState()=>_http1postState();
}
//create a Dart model
class AlbumPost{
  final int id;
  final String title;
  const AlbumPost({required this.id,required this.title});
  //converting server response to dart object
  factory AlbumPost.fromJson(Map<String, dynamic> json){
      return AlbumPost(id: json['id']??0, title:json['title']??" No title");
  }
  //convert dart object to json
  Map<String,dynamic> toJson(){
    return {"title":"PostRequest"};
  }
}
//Post request    
Future<AlbumPost> createAlbum(String title) async{
  final url=Uri.parse("https://jsonplaceholder.typicode.com/albums");
  final response=await http.post(url,
                                  headers:{'content-type':'application/json;charset=UTF-8'},//the header tells that request is JSON format and content type tells the server format of the body charset means in  utf-8 in this format the computer stores it   
                                          body:jsonEncode({"title":title}));
  if(response.statusCode==201){
    return AlbumPost.fromJson(jsonDecode(response.body));
  }
  else{
    throw Exception("Failed to create album (code: ${response.statusCode})");
  }
}

class _http1postState extends State<http1post>{
  TextEditingController _controller=TextEditingController();
  Future<AlbumPost>? _futureAlbum;
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title:Center(child: Text("Its about post request"),)),
    body:Padding(padding:EdgeInsets.all(16),
    child: Center(
      child: (_futureAlbum==null)?buildInputColumn():buildFutureColumn(),
    ),
    )
    );
  }
  Column buildInputColumn(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(hintText: "Enter the album title"),
        ),
        SizedBox(height: 23,),
        ElevatedButton(onPressed: (){
            setState(() {
              _futureAlbum=createAlbum(_controller.text);
            });
        }, child: Text("create album"))
      ],
    );
  }
  FutureBuilder<AlbumPost> buildFutureColumn(){
    return FutureBuilder<AlbumPost>(
      future:_futureAlbum,
      builder:(context,snapshot){
        if(snapshot.hasData){
          return Text("Created Title ${snapshot.data!.id} and title is ${snapshot.data!.title}");
        }
        else if(snapshot.hasError){
          return Text("Error occured ${snapshot.error}");
        }
        return CircularProgressIndicator();
      }
    );
  }
}

