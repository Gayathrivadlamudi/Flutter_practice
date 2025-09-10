import 'package:flutter/material.dart';
import 'dart:async';
void main(){
  runApp(MaterialApp(home:LinearProgressBarLoading()));
}
class LinearProgressBarLoading extends StatefulWidget {
  _LinearProgressBarLoadingState createState()=>_LinearProgressBarLoadingState();
}
class _LinearProgressBarLoadingState extends State<LinearProgressBarLoading>{
  bool? loading;
  double progress=0.1;
  @override
  void initState(){
    super.initState();
   loading=false;
   progress=0.0;
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("This is about Loading"),),
    body: Column(
      children: [
          loading!?Column(
            children: [
              LinearProgressIndicator(
                backgroundColor: Colors.black,
                valueColor: AlwaysStoppedAnimation(Colors.red),
                value: progress,
              ),
              Text("${(progress*100).round()}%"),
            ],
            
          )
          :Text("Press the download button")
      ],
    ) ,
    floatingActionButton: FloatingActionButton(onPressed: (){
      setState(() {
        loading=!loading!;
        _updateProgress();
      });  

    },
    tooltip: "downlaod",
      child: Icon(Icons.download,
    ),),
    );
    
  }
  void _updateProgress(){
    const oneSec=Duration(seconds: 1);
//Timer is a class present in async library so it has a callback which runs repetedly by given duration
    Timer.periodic(oneSec,(Timer t){
      setState(() {
        progress+=0.1;
        // if(progress==1.0){ if i kept like this it will not get stpped because double numbers can be 0.12,0.13....0.19.0.20 so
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