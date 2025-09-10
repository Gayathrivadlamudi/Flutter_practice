import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main(){
  runApp(MaterialApp
  (home:FormWidget()));
}
class FormWidget extends StatefulWidget{
  @override
  _FormWidgetState createState()=>_FormWidgetState();
}
class _FormWidgetState extends State<FormWidget>{
 final _formKey=GlobalKey<FormState>(); 
 Future<void> _pickDate(BuildContext context) async{
    DateTime? datePicked=await showDatePicker(context: context, 
    initialDate: DateTime.now(),
    firstDate: DateTime(1900),
    lastDate: DateTime(2100),
    );
    if(datePicked!=null){
      setState(() {
        dateController.text="${datePicked.day.toString().padLeft(2,"0")}/${datePicked.month.toString().padLeft(2,"0")}/${
          datePicked.year
        }";
      });
    }
 }
 final TextEditingController nameController = TextEditingController();
final TextEditingController rollController = TextEditingController();
final TextEditingController sectionController = TextEditingController();
final TextEditingController mobileController = TextEditingController();
final TextEditingController emailController = TextEditingController();
final TextEditingController pincodeController = TextEditingController();
final TextEditingController stateController = TextEditingController();
final TextEditingController cityController = TextEditingController();
final TextEditingController address1Controller = TextEditingController();
final TextEditingController address2Controller = TextEditingController();
final TextEditingController address3Controller = TextEditingController();
final TextEditingController landmarkController = TextEditingController();
final TextEditingController dateController=TextEditingController();

  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("Preferred Customer Application Form",
      style: TextStyle(fontSize: 19,color: Colors.white,fontWeight: FontWeight.w500),),
      backgroundColor: const Color.fromARGB(255, 4, 114, 8),
      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(19), 
    ),
    ),
    body: Padding(padding: EdgeInsets.all(14),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(width: 3,color:const Color.fromARGB(255, 12, 132, 16), ),
        borderRadius: BorderRadius.circular(21),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            offset: Offset(1, 1),
            blurRadius: 5,
          )
        ]
      ),
      child: Form(key: _formKey,
      child: Padding(padding: EdgeInsets.all(14),
      child: SingleChildScrollView(
       child:
       Column( children: [
        Padding(padding: EdgeInsets.only(top:14),child:TextFormField(
            keyboardType: TextInputType.name,
            controller: nameController,
            inputFormatters:[
              FilteringTextInputFormatter.allow(
                RegExp(r"[a-zA-z\s]")//here we used forward slash
              )
            ],
            
              decoration: InputDecoration(
              labelText: "Name",
               prefixIcon: Icon(Icons.person),
                hintText: "Enter your Name",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                  errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 21, 21, 21)),
    ),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid name";
                }
                else if(value.length>46){
                  return "Name length is exceded";
                }
                return null;
              },
          ),),
          
           SizedBox(height: 18),
           TextFormField(
            keyboardType:null,
            decoration: InputDecoration(
              labelText: "School Name",
              prefixIcon: Icon(Icons.school),
              hintText: "Enter your school",
              enabledBorder:OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide:BorderSide(width: 1.5),
              )
            ),
           ),
           SizedBox(height: 18,),
          TextFormField(
          keyboardType: TextInputType.number,
            controller: rollController,
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r"[0-9]"),
            )
          ],
              decoration: InputDecoration(
                labelText: "Roll Number",
                    prefixIcon: Icon(Icons.badge),
                hintText: "Enter your Roll Number",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                  errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 4, 4, 4)),
    ),
     focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Roll NO";
                }
                else if(value.length<10 || value.length>10){
                    return "Roll number length is exceded";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
          TextFormField(
            keyboardType: TextInputType.text,
              controller: sectionController,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r"[A|B]"),
              )
            ],
              decoration: InputDecoration(
                labelText: "Section",
                hintText: "Enter your Section",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                  errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),  
              
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Section";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
          TextFormField(
            keyboardType: TextInputType.number,
             controller: mobileController,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r"[0-9]{0,10}"),
              ),
               LengthLimitingTextInputFormatter(10),
            ],
              decoration: InputDecoration(
                labelText: "Mobile Number",
                    prefixIcon: Icon(Icons.phone),
                hintText: "Enter your Mobile Number",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 15, 15, 15)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),

              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Mobile Number";
                }
                else if(value.length<10 || value.length>10){
                  return "Mobile Number is Exceded";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
             TextFormField(
               controller: emailController,
              keyboardType: TextInputType.emailAddress,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                // RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$')
                  RegExp(r'[\w@.-]'), 


                ),
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                labelText: "Email",
                hintText: "Enter your Email",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Email";
                }
                else if (!RegExp(r'^[\w.-]+@([\w-]+\.)+[\w]{2,4}$').hasMatch(value)) {
      return "Enter a valid email address";
    }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: pincodeController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r"[0-9]"),
              ),
               LengthLimitingTextInputFormatter(6),
            ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_city),
                labelText: "Pincode *",
                hintText: "Enter your pincode",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid pincode";
                }
                else if(value.length<6 || value.length>6){
                  return "pincode length is exceded ";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: stateController,
              keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                labelText: "State *",
                hintText: "Enter your State",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid State";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
             TextFormField(
              controller: cityController,
                keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                labelText: "City *",
                hintText: "Enter your City",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                 focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid City";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
             TextFormField(
              controller: address1Controller,
                keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.apartment),
                labelText: "Address Line1*",
                hintText: "Enter your Address",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Address";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: address2Controller,
              keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.apartment),
                labelText: "Address Line2",
                hintText: "Enter your Address",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                 focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Address";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: address3Controller,
              keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.apartment),
                labelText: "Address Line3",
                hintText: "Enter your Address",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5,color: Colors.black),
                ),
                 focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Address";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: landmarkController,
              keyboardType: TextInputType.text,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-z]"),
                )
              ],
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.location_city),
                labelText: "Landmark *",
                hintText: "Enter your Landmark",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return "please enter valid Landmark";
                }
                return null;
              },
          ),
           SizedBox(height: 18),
           TextFormField(
            controller: dateController,
            decoration: InputDecoration(
              labelText: "Date Of Birth",
              suffixIcon: Icon(Icons.calendar_month),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
              ),
                 focusedBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5),
                ),
                 errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
                   focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),

            ),
           onTap: (){
            _pickDate(context);
           },
           ),
           SizedBox(height:8),
           ElevatedButton(
            
            style:ElevatedButton.styleFrom(
              padding: EdgeInsets.only(left:47,right: 47,top:15,bottom: 15),
              backgroundColor: Color.fromARGB(255, 12, 132, 16),
              shape:RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(21),
                
              )
            ),
            onPressed: (){
            if(_formKey.currentState!.validate()){  //validate is //! means that currentState is not null so we can perform validate
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Form submitted succesfully"),)
                
              );
                 nameController.clear();
                rollController.clear();
                sectionController.clear();
                mobileController.clear();
                emailController.clear();
                pincodeController.clear();
                stateController.clear();
                cityController.clear();
                address1Controller.clear();
                address2Controller.clear();
                address3Controller.clear();
                landmarkController.clear();
            }

           },
            child: Text("Register",style: TextStyle(fontSize: 21,color: Colors.white),))
        ],
      ),
      )),
    ),
    
    ),
     ) );
  }
}
