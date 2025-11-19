import 'package:cloud_firestore/cloud_firestore.dart';

class MessageModel{
  String currentUserId;
  String currentUserEmail;
  Timestamp timestamp;
  String receiverId;
  String message;

  MessageModel(this.currentUserId, this.currentUserEmail, this.timestamp,
      this.receiverId, this.message);


  Map<String, dynamic> toMap(){
    return{
      'currentUserId': currentUserId,
      'currentUserEmail': currentUserEmail,
      'timestamp': timestamp,
      'receiverId': receiverId,
      'message': message
    };
  }
}