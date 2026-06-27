import 'package:flutter/material.dart';
import '../login/login_page.dart';

class TombolLogin extends StatelessWidget {
  const TombolLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: MediaQuery.of(context).size.width - 2 * 24,
      child: ElevatedButton(
        onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
      },
      child: Text(
        "Masuk",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.red),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red, width: 3),
          borderRadius: BorderRadius.circular(15)
          )
        ),
      ),
    );
  }
}