import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home:form()));
}
class form extends StatefulWidget{
  @override
  _formState createState()=>_formState();
}
class _formState extends State<form>{
  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context){
    return Scaffold(
     appBar: AppBar(title: Text("Preferred Customer Application Form",style: TextStyle(color: Colors.white,
     fontWeight: FontWeight.w600,
     fontFamily: "Roboto",
     ),),
     backgroundColor: const Color.fromARGB(255, 4, 114, 8),), 
     body:Padding(padding: EdgeInsets.all(16),
     child:Container(
      decoration: BoxDecoration(border: Border.all(width: 3,color:Color.fromARGB(255, 4, 114, 8), 
      ),
      borderRadius: BorderRadius.circular(7),
      color: Colors.white,
      boxShadow: [
        // Right side (thicker shadow)
      BoxShadow(
        color: Colors.black, // darker
        offset: Offset(1, 1), // shadow towards right
        blurRadius: 5,
      
      ),
      // Left side (lighter shadow)
      BoxShadow(
        color: Colors.black, // lighter
        offset: Offset(-1, 1), // shadow towards left
        blurRadius: 5,
        
      ),
      ]
      ),
      child: Form(key:_formKey,
      child:SingleChildScrollView(
         child:Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(padding: EdgeInsets.all(12),
          child: Column(children: [
            TextFormField(
                    decoration: InputDecoration(
                      
                      prefixIcon: Icon(Icons.email),
                      labelText: "E-Mail",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                        borderSide: BorderSide(width: 29.0),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Pincode
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_on),
                      labelText: "Pincode *",
                      enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Colors.grey,   // Border color when not focused
        width: 3.0,           // Border thickness
      ),
    ),
                    ),
                  ),
                  SizedBox(height: 12),

                  // State
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "State *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // City
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "City *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 1
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line1 *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 2
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line2",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 3
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line3",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Landmark
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                      labelText: "Landmark *",
                      border: OutlineInputBorder(),
                    ),
                  ),

                   TextFormField(
                    decoration: InputDecoration(
                      labelText: "State *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // City
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "City *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 1
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line1 *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 2
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line2",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 3
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line3",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Landmark
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                      labelText: "Landmark *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                   TextFormField(
                    decoration: InputDecoration(
                      labelText: "State *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // City
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: "City *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 1
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line1 *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 2
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line2",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Address Line 3
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.apartment),
                      labelText: "Address Line3",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration:InputDecoration(
                      prefixIcon:Icon(Icons.home),
                      labelText:"Native Address",
                      hintText:"Enter your Native Text",
                     
                    )
                  ),
                  // Landmark
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.location_city),
                      labelText: "Landmark *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  TextFormField(
                    decoration:InputDecoration(
                      prefixIcon:Icon(Icons.alarm_sharp),
                      labelText:"Alaram",
                    ) ),
                   ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Form Submitted")),
                        );
                      }
                    },
                    child: Text("Register",
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
          ]
          ,),)
          
        ],
      ) ,
      ),)
     ),
     ))

    ;
  }
}