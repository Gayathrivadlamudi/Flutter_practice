import 'package:flutter/material.dart';
import 'api_service.dart';
void main(){
  runApp(CreatePostPage());
}
class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});
  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}
class _CreatePostPageState extends State<CreatePostPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();
  bool isLoading = false;
  String result = "";
  Future<void> _submitPost() async {
    setState(() {
      isLoading = true;
      result = "";
    });
    try {
      final response = await FirstApi.createPost(
        titleController.text,
        bodyController.text,
        1, // fake userId
      );
      setState(() {
        result = response.toString();
      });
    } catch (e) {
      setState(() {
        result = "Error: $e";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return 
    MaterialApp(home:Scaffold(
      appBar: AppBar(title: const Text("Create Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: "Body"),
            ),
            const SizedBox(height: 20),
            isLoading? const CircularProgressIndicator() : ElevatedButton(
                    onPressed: _submitPost,
                    child: const Text("Submit Post"),
                  ),
            const SizedBox(height: 20),
            Text(result),
          ],
        ),
      ),
    ));
  }
}
