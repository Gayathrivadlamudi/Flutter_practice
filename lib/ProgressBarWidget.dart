import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:ProgressBarWidget()));
}
class ProgressBarWidget extends StatefulWidget{
  const ProgressBarWidget({super.key});
  _ProgressBarWidgetState createState()=>_ProgressBarWidgetState();
}
class _ProgressBarWidgetState extends State<ProgressBarWidget>{
  bool? loading;
  bool? loadingcircular;
  @override
  //this initstate will run only once even if we write setState it will not execute
  void initState(){
    super.initState();
    loading=false;
    loadingcircular=false;
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title:Center(child:  Text("This is about ProgressBar"),)),
      body:
      Center(
        child: Container(
          padding: EdgeInsets.all(12),
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               loading!?LinearProgressIndicator():Center(child:
               Text("press button for downloading",style: TextStyle(fontSize: 25),)),
               SizedBox(height: 25,),
               loadingcircular!?CircularProgressIndicator():Text(""),
            ],
          )
        ),
      ) ,
      floatingActionButton: FloatingActionButton(onPressed: (){
        setState(() {
          loading=true;
          loadingcircular=true;
        });
      },
      child: Icon(Icons.download),
      ),
    );
  }
}