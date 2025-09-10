import 'dart:convert';// this is for encoding and decoding
import 'dart:math';// this for generating random numbers(nonce)
import 'package:cryptography/cryptography.dart';  //this provide AES-GCM algo
class AesGcmHelper{
   //this is used to group both encryption and decryption
   final AesGcm alogorithm=AesGcm.with256bits();// it deines about key how it should be 
   //says the lock expects a 256-bit key (32 bytes).
   

   //Making a Key
   Future<SecretKey> keyFromUtf8(String msg) async{
    final bytes=utf8.encode(msg);
    if(bytes.length!=32){
      throw ArgumentError("Key must be 32 bytes");
    }
    return SecretKey(bytes); //SecretKey object is just a container that holds these bytes safely
   }
   //creating a 12 byte unique number (nonce) for encryption
   List<int> newNonce(){
    final r=Random.secure();
    return List<int>.generate(12,(_)=>r.nextInt(256)); //this Random.secure().nextInt(256) generates a number between 0 to 256
   }
   //this function return plaintext to base64 which is encrypted form
   //add is extra data that needs to match on decrypt(helps detects tampering)
   Future<String> encrypttoBase63({required SecretKey key,required String plaintext ,List<int>? aad }) async{
    final nonce=newNonce();
    final secretBox= await alogorithm.encrypt(
    utf8.encode(plaintext)  , nonce: nonce,aad: aad );
    //secretBox.cipherText+secretbox.mac.bytes(tag)// this for gcm
    final combined=<int>[
      ...nonce,
      ...secretBox.cipherText,
      ...secretBox.mac.bytes,
    ];
    return base64Encode(combined);
   }
}