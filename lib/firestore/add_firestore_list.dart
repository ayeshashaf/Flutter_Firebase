
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/utils/utils.dart';
import 'package:flutter_firebase/widgets/round_button.dart';

class AddFirestoreList extends StatefulWidget {
  const AddFirestoreList({super.key});

  @override
  State<AddFirestoreList> createState() => _AddFirestoreListState();
}

class _AddFirestoreListState extends State<AddFirestoreList> {

  bool loading = false;
  final fireStore = FirebaseFirestore.instance.collection('User');
  final postController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Add Firestore List', style: TextStyle(color: Colors.white),),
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
            RoundButton(title: 'Add List',
                loading: loading,
                onTap: (){
                  setState(() {
                    loading = true;
                  });
                  String id = DateTime.now().millisecondsSinceEpoch.toString();
                  fireStore.doc(id).set({
                    'title' : postController.text.toString(),
                    'id' : id


                  }).then((vale){
                    setState(() {
                      loading = false;
                    });
                    Utils().toastMessage('Firestore List Added');

                  }).onError((error,stackTrace){
                    setState(() {
                      loading = false;
                    });
                  Utils().toastMessage(error.toString());
                  });
                })
          ],
        ),
      ),
    );
  }

}

