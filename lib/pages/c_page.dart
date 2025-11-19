import 'package:chat_app/chat/chat_service_test.dart';
import 'package:chat_app/components/my_text_field.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Chat extends StatelessWidget {
  TextEditingController _messageEditingController = TextEditingController();
  ChatService _chatService = ChatService();
  FirebaseAuth _auth = FirebaseAuth.instance;
  String receiverId, receiverEmail;
  Chat({super.key, required this.receiverId, required this.receiverEmail});

  sendMessage(){
    if(_messageEditingController.text != null){
      _chatService.sendMessage(receiverId, _messageEditingController.text);
      _messageEditingController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(receiverEmail),),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          userInput()
        ],
      ),
    );
  }

  Widget userInput(){
    return Row(
      children: [
        Expanded(child: MyTextField(hintText: "write your message", isObscure: false, textController: _messageEditingController)),
        IconButton(onPressed: (){sendMessage();}, icon: Icon(Icons.arrow_forward))
      ],
    );
  }

  Widget _buildMessageList(){
    return StreamBuilder(
        stream: _chatService.getMessages(receiverId, _auth.currentUser!.uid),
        builder: (context, snapshot){

          if(snapshot.hasError){
            return Text("Error..");
          }

          if(snapshot.connectionState == ConnectionState.waiting){
            return Text("Loading");
          }

          return ListView(
            children: snapshot.data!.docs.map((doc) => _buildMEssageListItem(doc)).toList()
          );
        }
    );
  }

  Widget _buildMEssageListItem(DocumentSnapshot doc){
      Map<String, dynamic> data = doc.data() as Map<String, dynamic> ;
      return Padding(
        padding: const EdgeInsets.all(18.0),
        child: Text(data['message']),
      );
  }
}
