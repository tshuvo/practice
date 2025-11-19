import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/chat/chat_service.dart';
import 'package:chat_app/components/my_text_field.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  String receiverEmail;
  String receiverId;
  ChatPage({super.key, required this.receiverEmail, required this.receiverId});
  
  
  final TextEditingController _messageController = TextEditingController();
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();
  
  
  void sendMessage() async {
    if(_messageController.text.isNotEmpty){
      await _chatService.sendMessage(receiverId, _messageController.text);
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text(receiverEmail)),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),
          _buildUserInput()
        ],
      ),
    );
  }
  
  Widget _buildMessageList(){
    // _authService.getCurrentUser().uid;
    String senderId = _authService.getCurrentUser().uid;
    return StreamBuilder(
        stream: _chatService.getMessage(receiverId, senderId), 
        builder: (context, snapshot){
          if(snapshot.hasError){
            return const Text("error");
          }
          
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Text("Loading..");
          }
          
          return ListView(
            children: snapshot.data!.docs.map((doc) => _buildMessageItem(doc)).toList(),
          );
          
        }
    
    );
    
  }
  
  Widget _buildMessageItem(DocumentSnapshot doc){
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    bool isCurrentUser = data['senderId'] == _authService.getCurrentUser().uid;
    return Column(
      crossAxisAlignment: isCurrentUser? CrossAxisAlignment.end: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(15),
            margin: EdgeInsets.symmetric(vertical: 2.5, horizontal: 20),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(12),
              color: isCurrentUser? Colors.green: Colors.grey
            ),
            child: Text(data["message"]))

      ],
    );
  }
  
  Widget _buildUserInput(){
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0, right: 10),
      child: Row(
        children: [
         Expanded(child: MyTextField(hintText: "type a message", isObscure: false, textController: _messageController)),
          Container(
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle
              ),
              child: IconButton(onPressed: sendMessage, icon: Icon(Icons.arrow_forward, color: Colors.white,)))
        ],
      ),
    );
  }
}
