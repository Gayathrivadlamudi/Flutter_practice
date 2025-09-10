//slider it is a input widget where we can set a range by dragging or pressing
//the value is stored in a varaible and changes when the user tries to drag or press the thumb


import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:Slider1()));
}
class Slider1 extends StatefulWidget{
  const Slider1({super.key});
  @override
  _Slider1State createState()=>_Slider1State();
}
class _Slider1State extends State<Slider1>{
  double sliderValue=20.0;
  RangeValues _currentRangeValues=const RangeValues(20,60);

  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("This is about Slider"),),
    body:Center(
      child: Slider(
        value:sliderValue,
        min:0.0,
        max:50.0,
        // label:sliderValue.round().toString(),
        //we also have range values
        label: "Value is ${sliderValue.round().toString()}",
        divisions:15,
        activeColor: Colors.blue,
        inactiveColor: Colors.pink,
        onChanged:(double newValue){
          setState(() {
            sliderValue=newValue;
          });
        },
        //so it says the value loud
          //to set current range values
          // //labels:RangeLabels(
          // _currentRangeValues.start.round().toString(),
          // _currentRangeValues.end.round().toSigned(),
          //)
        semanticFormatterCallback: (double newValue){
          return '${newValue.round()} dollars';
        },

      ),
    )
    );
  }
}