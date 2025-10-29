import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
class AuthService{
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  getCurrentUser(){
    return _auth.currentUser;
  }


  Future<UserCredential> signInWithEmailPassword(String email, password) async{
    try{
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      _firestore.collection("Users").doc(userCredential.user!.uid).set(
          {
            'uid' :  userCredential.user!.uid,
            'email': userCredential.user!.email,
          }
      );
      return userCredential;
    }on FirebaseAuthException catch (e){
      Fluttertoast.showToast(msg: e.code);
      throw Exception(e.code);
    }

  }

  Future<UserCredential> signUpWithEmailAndPassword(String email, password) async{

    print(email);

    if (email.isEmpty || password.isEmpty) {
      throw Exception("Email and password cannot be empty");
    }

    try{
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      _firestore.collection("Users").doc(userCredential.user!.uid).set(
        {
          'uid' :  userCredential.user!.uid,
          'email': userCredential.user!.email,
        }
      );
      return userCredential;
    } on FirebaseAuthException catch(e){
      Fluttertoast.showToast(msg: e.code);
      throw Exception(e.code);
    }
  }


  Future<void> logout() async{
    return await _auth.signOut();
  }
}