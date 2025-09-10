//checkBox it holds the boolean value ,a marked checkbox means true and a unMarked CheckBox means false
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:CheckBoxWidget()));
}
class CheckBoxWidget extends StatefulWidget{
  @override
  _CheckBoxWidgetState createState()=>_CheckBoxWidgetState();
}
class _CheckBoxWidgetState extends State<CheckBoxWidget>{
  bool valueOne=false;
  bool valueTwo=false;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("This is About CheckBox"),),
      body: Column(
        children: [
          Row(
            children: [
              Text("Need to concentrate then only you can see the results"),
              SizedBox(width: 12,),
              ],
          ),
          Row(children: [
             Text("Damn! yes"),
              Checkbox(value: this.valueOne, onChanged:(bool? value){ //In Flutter, Checkbox can give you true, false, or sometimes even null. so we use ?
                setState(() {
                  this.valueOne=value!=null;//means the value is 100 percent is not null
                });
              },
              activeColor: Colors.green,
              checkColor: Colors.blue,
              ),
               SizedBox(width: 12,),
              Text("Damn do It"),
              Checkbox(
                value: this.valueTwo,
                onChanged: (bool? value){
                  setState(() {
                    this.valueTwo=value!;
                  });
                },
                activeColor: Colors.green,//this is for background color
                checkColor: const Color.fromARGB(255, 229, 33, 243),// this is for tick mark color
              ),
          ],),
          CheckboxListTile(value: this.valueOne, onChanged: (bool? value){
            this.valueOne=value!;
          },
          title: Text("You can do it)",
          ),
          subtitle: Text("yes i belive in you"),
           activeColor: Colors.green,//this is for background color
                checkColor: const Color.fromARGB(255, 229, 33, 243),// this is for tick mark color
          )  
        ],
      ),
    );
  }
}