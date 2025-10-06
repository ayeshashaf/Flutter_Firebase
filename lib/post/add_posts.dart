import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/utils/utils.dart';
import 'package:flutter_firebase/widgets/round_button.dart';

class AddPosts extends StatefulWidget {
  const AddPosts({super.key});

  @override
  State<AddPosts> createState() => _AddPostsState();
}

class _AddPostsState extends State<AddPosts> {

  bool loading = false;
  final firebaseRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: "https://flutterfirebase-73ae6-default-rtdb.firebaseio.com/",
  ).ref('Post');
  final postController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Add Posts', style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
             SizedBox(height: 30,),
            TextFormField(
              maxLines: 4,
              controller: postController,
              decoration: InputDecoration(
            hintText: 'What is in your mind?',
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 30,),
            RoundButton(title: 'Add Post',
                loading: loading,
                onTap: (){
              setState(() {
                loading = true;
              });
                firebaseRef.child(DateTime.now().millisecondsSinceEpoch.toString()).set({
                'title' : postController.text.toString(),
                  'id' : DateTime.now().millisecondsSinceEpoch.toString()
                }).then((value){
                  setState(() {
                    loading = false;
                  });
                  Utils().toastMessage('Post Added');
                }).onError((error,stackTrace){
                  setState(() {
                    loading = false;
                  });
                  debugPrint(error.toString());
                  Utils().toastMessage(error.toString());
                });
            })
          ],
        ),
      ),
    );
  }
}
