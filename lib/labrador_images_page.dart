import 'package:flutter/material.dart';
import 'api_service.dart';
void main(){
  runApp(LabradorImagesPage());
}
class LabradorImagesPage extends StatelessWidget{
  const LabradorImagesPage({super.key});
  @override
  Widget build(BuildContext context) {
      return  MaterialApp(home:      Scaffold(
        appBar: AppBar(title: Text("Learning About API"),),
        body: FutureBuilder(//as we need to work with a future
          future:FirstApi.getData() , 
          builder: (context,snapshot){
            if(snapshot.connectionState==ConnectionState.waiting){
              return 
              Column(
                children: [
                   Center(child: Text("the data is still loading"),),
                   Center(child: CircularProgressIndicator(),),
                ],
              );
             
            }
            else if(snapshot.hasError){
              return Center(child: Text("Error ${snapshot.error}"),);
            }
            else{
              final images=snapshot.data!;
              return GridView.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8

              ),
              itemCount: images.length,
              itemBuilder: (context,index){
                return Image.network(images[index]);
              },
              
              );
            }
          }),
      ),);

  }
}