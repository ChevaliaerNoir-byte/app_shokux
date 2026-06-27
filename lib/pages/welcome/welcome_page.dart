import 'package:flutter/material.dart';
import './tombol_registrasi.dart';
import './tombol_login.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 12),
          children: [
            Image.asset('assets/img/welcome_logo.png',height: 300,fit: BoxFit.fill),
            SizedBox(height: 15),
            Text(
              "Selamat Datang",
              style:TextStyle(
                fontSize:36,
                color:Colors.red,
                fontWeight: FontWeight.w500,
                shadows: [
                  Shadow(color: Colors.white, offset: Offset(-1, -1)),
                  Shadow(color: Colors.white, offset: Offset(1, -1)),
                  Shadow(color: Colors.white, offset: Offset(1, 1)),
                  Shadow(color: Colors.white, offset: Offset(-1, 1)),
                ]
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Text(
              "Restourant Shoku X adalah restourant jepang berbasis web dengan melakukan pemesanan melalui qr code",
              style:TextStyle(
                fontSize:20,
                color:Colors.red,
                fontWeight: FontWeight.w500,
                shadows: [
                  Shadow(color: Colors.white, offset: Offset(-1, -1)),
                  Shadow(color: Colors.white, offset: Offset(1, -1)),
                  Shadow(color: Colors.white, offset: Offset(1, 1)),
                  Shadow(color: Colors.white, offset: Offset(-1, 1)),
                ]
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 51),
            TombolRegistrasi(),
            SizedBox(height: 15),
            TombolLogin()
          ],
        ),
      ),
    );
  }
}