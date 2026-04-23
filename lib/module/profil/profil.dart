import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Profil"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.green,
            height: 200,
            padding: EdgeInsets.only(right:152.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 16.0,
              children: [
                CircleAvatar(
                  radius: 50,
                  child: Icon(Icons.person),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8.0,
                    children: [
                      Text("bonjour"),
                      Text("John Doe"),

                    ],
                  )
              ],
            ),
          )
        ],
      ),
    );
  }

}