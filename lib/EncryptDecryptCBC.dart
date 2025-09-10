import 'dart:math';

import 'package:encrypt/encrypt.dart' as enc;
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp(home: EncryptDecryptCBC(),));
}
class EncryptDecryptCBC extends StatefulWidget{
  @override
  EncryptDecryptCBC({super.key});
  _EncryptDecryptCBCState createState()=>_EncryptDecryptCBCState();
}
class _EncryptDecryptCBCState extends State<EncryptDecryptCBC>{
  String msgEncryp="";
  String msgDecryp="";
   bool showContainer=true;
  TextEditingController msgController=TextEditingController();
  @override
  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("This is Encryption and Decryption"),),
    backgroundColor: const Color.fromARGB(255, 2, 36, 64),
    body: Column(
      children: [
        Padding(padding: EdgeInsets.only(top:250),
        child: Center(child: Text("Security",style: TextStyle(color: Colors.white,fontSize: 25),),)),
        showContainer?  Container(
          margin: EdgeInsets.only(top:23),
          height: 230,
          width: 280,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(23),
            boxShadow:[ 
              BoxShadow( color: Colors.black, // semi-transparent shadow
        offset: Offset(10,10),   //positive means right and bottom and -ve means left and top              // moves shadow to bottom-right
        blurRadius: 8,                        // makes shadow softer
        spreadRadius: 2,)]
          ),
          
          child: Column(
            children: [
            Padding(padding: EdgeInsets.only(top:50,left:12,right: 12,bottom: 14),
            child:TextFormField(
                controller: msgController,
                decoration: InputDecoration(
                  labelText: "Enter Message",
                  enabledBorder:   OutlineInputBorder(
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
              )),
              Padding(padding:EdgeInsets.only(top:18,left:12,right: 12,bottom: 16),
              child: ElevatedButton(
                style:ElevatedButton.styleFrom(
                  padding: EdgeInsets.fromLTRB(28,16,28,16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  backgroundColor: const Color.fromARGB(255, 6, 50, 87)
                ),
                onPressed: (){
                  encrypDecryp();
               setState((){
                 showContainer=false;
                 });
              }, child: Text("Convert",style: TextStyle(color: Colors.white,fontSize:21),)),
               )
              
            ],
          ),
        ): Container(
          margin: EdgeInsets.only(top:23),
          height: 270,
          width: 340,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(23),
            boxShadow:[ 
              BoxShadow( color: Colors.black, // semi-transparent shadow
        offset: Offset(10,10),   //positive means right and bottom and -ve means left and top              // moves shadow to bottom-right
        blurRadius: 8,                        // makes shadow softer
        spreadRadius: 2,   )]
          ),
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  Center(child: Text("Encryption Msg ${msgEncryp}\n\n Decryption msg ${msgDecryp}",style: TextStyle(fontSize: 23),),),
                  SizedBox(height: 14,),
                  ElevatedButton(
                style:ElevatedButton.styleFrom(
                  padding: EdgeInsets.fromLTRB(28,16,28,16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  backgroundColor: const Color.fromARGB(255, 6, 50, 87)
                ),
                onPressed: (){
              
               setState(() {
                print("Encrypted msg ${msgEncryp}");
                print("Decrypted msg ${msgDecryp}");
                 showContainer=true;
                 msgController.text="";
               });
              }, child: Text("Convert Again",style: TextStyle(color: Colors.white,fontSize:21),)),
            ],
          )
          
         
        )
      ],
    ),
    );
  }
   void encrypDecryp(){

  final key=enc.Key.fromUtf8("AIOWZVEU922NW4JX4HNKRVYGE2OST610");
  final iv=enc.IV.fromLength(16);
  //creating AES encrypter in CBC mode
  final encrypter=enc.Encrypter(enc.AES(key,mode:enc.AESMode.cbc));
  //Encrypt a plain text
  final plainText=msgController.text;
   final encryptedObj = encrypter.encrypt(plainText, iv: iv);
  msgEncryp = encryptedObj.base64;
    msgDecryp = encrypter.decrypt(enc.Encrypted.fromBase64(msgEncryp), iv: iv);
  //printing
  print("originalText:$plainText");
  print("Encrypted ${msgEncryp}");
  print("Decrypted Text: $msgDecryp");
 }
}
