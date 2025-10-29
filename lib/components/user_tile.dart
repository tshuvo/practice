import 'package:flutter/material.dart';

class UserTile extends StatelessWidget {
  
  final String userName;
  final void Function()? onTap;
  const UserTile({super.key, required this.userName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(vertical: 3, horizontal: 10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          children: [
            Icon(Icons.person),
            SizedBox(width: 5,),
            Text(userName, style: TextStyle(fontSize: 18),)
          ],
        ),
      ),
    );
  }
}
