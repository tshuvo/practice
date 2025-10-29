import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/components/my_button.dart';
import 'package:chat_app/components/my_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {

   final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();
   void Function()? onTap;
  LoginPage({super.key, required this.onTap});

  Login(BuildContext context) async{
    final AuthService auth = AuthService();

    try{
      await auth.signInWithEmailPassword(_emailController.text, _pwController.text);
    }catch(e){
      showDialog(context: context, builder: (context) => AlertDialog(
        title: Text(e.toString()),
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
            Icon(Icons.message, size: 60, color: Theme.of(context).colorScheme.primary,),
            SizedBox(height: 25,),
            Text("Welcome back, you've been missed.", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 16),),
            SizedBox(height: 15,),
            MyTextField(hintText: "Email",isObscure: false, textController: _emailController,),
            SizedBox(height: 10,),
            MyTextField(hintText: "Password", isObscure: true, textController: _pwController,),
            SizedBox(height: 10,),
            MyButton(buttonText: "Login",onTap:() async {
              await Login(context);
            },),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Not a member? ", style: TextStyle(color: Theme.of(context).colorScheme.primary),),
                GestureDetector(
                    onTap: onTap,
                    child: Text("Register", style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold))),
              ],
            )
          ],
        ),
      ),
    );
  }
}
