import 'package:chat_app/pages/settings.dart';
import 'package:flutter/material.dart';

import '../auth/auth_service.dart';
class MyDrawer extends StatelessWidget {

  void logout(){
    final _authService = AuthService();
    _authService.logout();
  }

  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.grey[350],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              DrawerHeader(child: Center(child: Icon(Icons.person, size: 40,))),
              Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: ListTile(title: Text("Home"), leading: Icon(Icons.home), onTap: (){
                  Navigator.pop(context);
                },),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 18.0),
                child: ListTile(title: Text("Settings"), leading: Icon(Icons.settings),  onTap: (){

                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Settings()));

                },),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 18.0, bottom: 20),
            child: Center(child: ListTile(title: Text("Logout"), leading: Icon(Icons.logout),  onTap: (){
              logout();
            },)),
          ),
        ],
      ),
    );
  }
}
