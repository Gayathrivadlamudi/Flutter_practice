import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(
    home:imageWidget(),
  ));
}
class imageWidget extends StatefulWidget{
  @override
  _imageWidgetState createState()=>_imageWidgetState();
}
class _imageWidgetState extends State<imageWidget>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title:Tab()),
      body: Center(
        child: Column(
          children: [
            Image.asset("assets/image.png"),
            // we can modify te image size also by using width and height
            Image.network("https://up.yimg.com/ib/th/id/OIP.1LdnE-Ob7z_xfNzgqVW5jQHaEK?pid=Api&rs=1&c=1&qlt=95&w=197&h=110"),

            //when we load images it will display suddenly for images that are loaded from internet
            //so fadeIn solves this this can be acheived by placeing an image unitl the main image is loaded
            FadeInImage(placeholder: AssetImage("assets/image.png")
            , image: NetworkImage("https://up.yimg.com/ib/th/id/OIP.1LdnE-Ob7z_xfNzgqVW5jQHaEK?pid=Api&rs=1&c=1&qlt=95&w=197&h=110"),
            fadeInDuration: Duration(milliseconds: 1500),
            )
          ],
        ),
        // child: Image.asset("assets/image.png"),
      ),
    );
  }
}