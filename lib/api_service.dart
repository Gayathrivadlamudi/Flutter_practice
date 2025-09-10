import "dart:convert";// this is used to convert JSON text to dart objects
import "package:http/http.dart" as http; //this is package we agged in pubspec.yaml which is used to make api requests
class FirstApi{
  static const String baseUrl="https://dog.ceo/api";
  //Future mean it is telling this fuctoion will give result later like a promise ,we can use await by using async 
  //we use await to tell dart that first complete then continue with yours execution
  static Future<List<dynamic>> getData() async{
    final url=Uri.parse("$baseUrl/breed/labrador/images");
    final response=await http.get(url);
    //now this response stores servers answers
    if(response.statusCode==200){
      final json=jsonDecode(response.body);//this is used to json string into dart object
      final List<dynamic> lists=json['message'];
      //convert dynamic list to String
      return lists.map((e)=>e.toString()).toList();
    }
    else{
      throw Exception("failed to get the data ${response.statusCode}");
    }
  }
    static const String baseUrl1 = "https://jsonplaceholder.typicode.com";

  // POST: create a new post
  static Future<Map<String, dynamic>> createPost(
      String title, String body, int userId) async {
    final response = await http.post(
      Uri.parse("$baseUrl1/posts"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "body": body,
        "userId": userId,
      }),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body); // new post data
    } else {
      throw Exception("Failed to create post. Status: ${response.statusCode}");
    }
  }

}
