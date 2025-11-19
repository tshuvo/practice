import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/model/message_model.dart';
import 'package:chat_app/model/message_test_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {

    FirebaseFirestore _firestore = FirebaseFirestore.instance;
    FirebaseAuth _auth = FirebaseAuth.instance;

    Future<void> sendMessage(String receiverId, message) async{
      String userId = _auth.currentUser!.uid;
      String userEmail = _auth.currentUser!.email!;
      Timestamp timestamp = Timestamp.now();

      MessageModel mm = MessageModel(userId, userEmail, timestamp, receiverId, message);

      List<String> ids = [userId, receiverId];
      ids.sort();
      String uniqueId = ids.join("_");

      await _firestore.collection("chat_room").doc(uniqueId).collection("messages").add(mm.toMap());
    }


    Stream<QuerySnapshot> getMessages(String receiverId, currentId){
      List<String> ids = [currentId , receiverId];
      ids.sort();
      String uniqueId = ids.join("_");

      return _firestore.collection("chat_room").doc(uniqueId).collection("messages")
          .orderBy("timestamp", descending: false).snapshots();
    }
}