import "package:dio/dio.dart";
import "package:flutter/material.dart";
void main(){
  runApp(MaterialApp(home:DioGetPost()));
}
class AlbumDio{
  final int id;
  final String title;
  //this is normal constructor
  AlbumDio({required this.title,required this.id});
  //named constructor changing (or converting) the json into dart object
  factory AlbumDio.fromJson(Map<String,dynamic> json){
    return AlbumDio(title: json["title"]??"No title", id: json["id"]??0);
  }
}

class DioGetPost extends StatefulWidget{
  const DioGetPost({super.key});
  @override
  _DioGetPostState createState()=>_DioGetPostState();
}
class _DioGetPostState extends State<DioGetPost>{
  final Dio dio=Dio();//Here the Dio class is inBuilt class which is present in Dio package by using this instance we can send and get requests
  TextEditingController _controller=TextEditingController();
  Future<AlbumDio>? _futureAlbum;
  AlbumDio? _fetchedAlbum;

    //Get request
    Future<void> fetchAlbum() async{
      try{
        Response response=await dio.get("https://jsonplaceholder.typicode.com/albums/1");
       setState((){
          _fetchedAlbum=AlbumDio.fromJson(response.data);
        });
      }
      catch(e){
        print(e);
      }
    }

    //post request
    Future<void> createAlbum(String title) async{
      try{
        Response response=await dio.post("https://jsonplaceholder.typicode.com/albums",
                                          data:{'title':title});//here we no need to encode it thats the difference between dio and http
       setState(() {
         _futureAlbum=Future.value(AlbumDio.fromJson(response.data));
       });                                   

      }
      catch(e){
        print(e);
      }
    }


  @override
  Widget build(BuildContext context){
    return Scaffold(appBar:AppBar(title: Center(child:Text("This is about DioGetAndDioPost")),),
    body:Padding(padding: EdgeInsets.all(23),
    child:Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children:[
        ElevatedButton(onPressed:fetchAlbum,
        child: Text("FetchAlbum"),
        ),
        SizedBox(height:23),
        if(_fetchedAlbum!=null)
          Text("Fetched Album: ${_fetchedAlbum!.id} - ${_fetchedAlbum!.title}",style:TextStyle(fontSize:18)),
        Divider(height: 40,thickness:2),

        //psot rewuest
        TextField(
          controller:_controller,
          decoration:InputDecoration(hintText:"Enter new album"),
        ),
        SizedBox(height: 20,),
        ElevatedButton(onPressed: ()=>createAlbum(_controller.text), 
        child:Text("createAlbum")),
        SizedBox(height: 20,),
        if(_futureAlbum!=null)
          FutureBuilder<AlbumDio>(future:_futureAlbum,
          builder:(context,snapshot){
            if(snapshot.connectionState==ConnectionState.waiting){
              return CircularProgressIndicator();
            }
            else if(snapshot.hasData){
              return Text("created album:${snapshot.data!.id} - ${snapshot.data!.title}");
            }
            else if(snapshot.hasError){
              return Text("Error ${snapshot.error}");
            }
            else{
              return SizedBox();
            }
          })
        
      ]
    ),)
    );
  }
}