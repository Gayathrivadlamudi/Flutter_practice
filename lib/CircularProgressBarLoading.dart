import 'package:flutter/material.dart';
import 'dart:async';
void main(){
  runApp(MaterialApp(home: CircularProgressBarLoading(),));
}
class CircularProgressBarLoading extends StatefulWidget {
 const  CircularProgressBarLoading({super.key});
 _CircularProgressBarLoadingState createState()=>_CircularProgressBarLoadingState();
}
class _CircularProgressBarLoadingState extends State<CircularProgressBarLoading>{
  bool? loading=false;
  double progress=0.0;
  @override
  void initState(){
    super.initState();
    loading=false;
    progress=0.0;
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("This is about Circular Loading"),),
      body: Column(
        children: [
          Center(child: Padding(padding: EdgeInsets.only(top: 23),child: loading!?
           Column(children: [ CircularProgressIndicator(
            backgroundColor: Colors.black,
            valueColor: AlwaysStoppedAnimation(Colors.red),
            value: progress,
          ),
          Center(child: Text("${(progress*100).round()}%"),)],)
          :Center(child: Text("Press Download Button to get the files "),),)
          
           )
        
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        setState((){
          loading=true;
          upgrage_Progress();
        });
        print("itit wi It will download need to wait");
      },
      child: Icon(Icons.download)),
    );
  }
  void upgrage_Progress(){
    final oneSec=Duration(seconds: 1);
    Timer.periodic(oneSec, (Timer t){
      setState((){
        progress+=0.1;
        if(progress.toStringAsFixed(1)=="1.0"){
          loading=false;
          setState(() {
            progress=0.0;
          });
          t.cancel();
        }
      });
    });
  }
}