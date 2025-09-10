import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Form1(),
  ));
}

class Form1 extends StatefulWidget {
  @override
  _Form1State createState() => _Form1State();
}

class _Form1State extends State<Form1> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.person),
                  labelText: "Name",
                  hintText: "Enter your Name",
                ),
                validator: (value){
                  if(value==null || value.isEmpty){
                    return "please Enter Validate Name";
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.email),
                  labelText: "Email",
                  hintText: "Enter your Email",
                ),
                 validator: (value){
                  if(value==null || value.isEmpty){
                    return "please Enter Validate Email";
                  }
                  return null;
                },
              ),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  icon: Icon(Icons.lock),
                  labelText: "Password",
                  hintText: "Enter your Password",
                ),
                 validator: (value){
                  if(value==null || value.isEmpty){
                    return "please Enter Validate Password";
                  }
                  return null;
                },
              ),
              SizedBox(height: 50),
              Padding(padding: EdgeInsets.only(left: 160),
              child:  ElevatedButton(
                
                onPressed: () {

                  if(_formKey.currentState!.validate()){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("form submitted succesfuly"))
                    );
                     _formKey.currentState!.reset();
                   
                  }

                  // if (_formKey.currentState!.validate()) {
                  //   // Do something
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(content: Text("Form Submitted")),
                  //   );
                  // }
                  print("this is form submit button");
                },
                child: Text("Submit"),
              ),)
             
            ],
          ),
        ),
      ),
    );
  }
}
