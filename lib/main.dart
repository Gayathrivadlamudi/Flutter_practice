// //we can give icons size,color
//  TextFormField(
//           keyboardType: TextInputType.number,
//             controller: rollController,
//           inputFormatters: [
//             FilteringTextInputFormatter.allow(
//               RegExp(r"[0-9]"),
//             )
//           ],
//               decoration: InputDecoration(
//                 labelText: "Roll Number",
//                     prefixIcon: Icon(Icons.badge),
//                 hintText: "Enter your Roll Number",
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide(width: 1.5),
//                 ),
//                  focusedBorder: OutlineInputBorder(
//                    borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide(width: 1.5),
//                 ),
//                   errorBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(15),
//       borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 4, 4, 4)),
//     ),
//      focusedErrorBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                     borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
//               ),
//               validator: (value){
//                 if(value==null || value.isEmpty){
//                   return "please enter valid Roll NO";
//                 }
//                 else if(value.length<10 || value.length>10){
//                     return "Roll number length is exceded";
//                 }
//                 return null;
//               },
//           ),


























// // import 'package:flutter/material.dart';

// // void main() => runApp(MyApp());

// // /// This Widget is the main application widget.
// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false, // remove debug banner
// //       home: MyStackWidget(),
// //     );
// //   }
// // }

// // class MyStackWidget extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Flutter IndexedStack Example"),
// //       ),
// //       body: Center(
// //         child: IndexedStack(
// //           index: 1, // change this to 1 to see Second Widget
// //           children: <Widget>[
// //             Container(
// //               height: 300,
// //               width: 400,
// //               color: Colors.green,
// //               child: Center(
// //                 child: Text(
// //                   'First Widget',
// //                   style: TextStyle(color: Colors.white, fontSize: 20),
// //                 ),
// //               ),
// //             ),
// //             Container(
// //               height: 250,
// //               width: 250,
// //               color: Colors.blue,
// //               child: Center(
// //                 child: Text(
// //                   'Second Widget',
// //                   style: TextStyle(color: Colors.white, fontSize: 20),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }



























// //this is about a stack having a container and two positioned containers


// // import 'package:flutter/material.dart';

// // void main() => runApp(MyApp());

// // /// This Widget is the main application widget.
// // class MyApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: MyStackWidget(),
// //     );
// //   }
// // }

// // class MyStackWidget extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Flutter Stack Widget Example"),
// //       ),
// //       body: Center(
// //         child: Stack(
// //           fit: StackFit.passthrough,
// //           clipBehavior: Clip.none, // ✅ replaces overflow: Overflow.visible
// //           children: <Widget>[
// //             // Max Size Widget
// //             Container(
// //               height: 300,
// //               width: 400,
// //               color: Colors.green,
// //               child: Center(
// //                 child: Text(
// //                   'Top Widget: Green',
// //                   style: TextStyle(color: Colors.white, fontSize: 20),
// //                 ),
// //               ),
// //             ),

// //             // Blue Positioned Widget (top-right)
// //             Positioned(
// //               top: 30,
// //               right: 20,
// //               child: Container(
// //                 height: 100,
// //                 width: 150,
// //                 color: Colors.blue,
// //                 child: Center(
// //                   child: Text(
// //                     'Middle Widget',
// //                     style: TextStyle(color: Colors.white, fontSize: 20),
// //                   ),
// //                 ),
// //               ),
// //             ),

// //             // Orange Positioned Widget (top-left)
// //             Positioned(
// //               top: 30,
// //               left: 20,
// //               child: Container(
// //                 height: 100,
// //                 width: 150,
// //                 color: Colors.orange,
// //                 child: Center(
// //                   child: Text(
// //                     'Bottom Widget',
// //                     style: TextStyle(color: Colors.white, fontSize: 20),
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }


































// // import 'package:flutter/material.dart';

// // void main() => runApp(MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: ClipExample(),
// //     ));

// // class ClipExample extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text("Stack clipBehavior Example")),
// //       body: Center(
// //         child: Container(
// //           width: 200,
// //           height: 200,
// //           color: Colors.grey[300], // boundary of stack
// //           child: Stack(
// //             clipBehavior: Clip.hardEdge, // change to Clip.none and see the difference
// //             children: [
// //               Positioned(
// //                 left: 150,
// //                 bottom: 150,
// //                 child: Container(
// //                   width: 200,
// //                   height: 200,
// //                   color: const Color.fromARGB(255, 211, 140, 135),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // // }
//   TextFormField(
//             keyboardType: TextInputType.text,
//               controller: sectionController,
//             inputFormatters: [
//               FilteringTextInputFormatter.allow(
//                 RegExp(r"[A|B]"),
//               )
//             ],
//               decoration: InputDecoration(
//                 labelText: "Section",
//                 hintText: "Enter your Section",
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide(width: 1.5),
//                 ),
//                  focusedBorder: OutlineInputBorder(
//                    borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide(width: 1.5),
//                 ),
//                   errorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(15),
//                   borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 1, 0, 0)),),
//                    focusedErrorBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(15),
//                     borderSide: BorderSide(width: 1.5, color: const Color.fromARGB(255, 11, 11, 11)),),
//               ),

//               validator: (value){
//                 if(value==null || value.isEmpty){
//                   return "please enter valid Section";
//                 }
//                 return null;
//               },
//           ),