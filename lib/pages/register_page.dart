import 'package:chat_app/auth/auth_service.dart';
import 'package:flutter/material.dart';

import '../components/my_button.dart';
import '../components/my_text_field.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  void Function()? onTap;

  RegisterPage({super.key, required this.onTap});


  register(BuildContext context){
    print("going to register");
    final _auth = AuthService();
    if(_pwController.text == _confirmPassController.text){
      try{
        _auth.signUpWithEmailAndPassword(_emailController.text, _pwController.text);
      }catch (e){
        showDialog(context: context, builder: (context) => AlertDialog(title: Text(e.toString()),) );

      }

    }else{
      showDialog(context: context, builder: (context) => AlertDialog(
        title: Text("password not matched!!"),
      ));
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.message, size: 60,color: Theme.of(context).colorScheme.primary,),
            SizedBox(height: 25,),
            Text("Let's create an account for you.", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 16),),
            SizedBox(height: 15,),
            MyTextField(hintText: "Email",isObscure: false, textController: _emailController,),
            SizedBox(height: 10,),
            MyTextField(hintText: "Password", isObscure: true, textController: _pwController,),
            SizedBox(height: 10,),
            MyTextField(hintText: "Confirm Password", isObscure: true, textController: _confirmPassController,),
            SizedBox(height: 10,),
            MyButton(buttonText: "Register", onTap: () => register(context),),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account? ", style: TextStyle(color: Theme.of(context).colorScheme.primary),),
                GestureDetector(
                    onTap: onTap,
                    child: Text("Login", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold))),
              ],
            )
          ],
        ),
      ),
    );
  }
}
