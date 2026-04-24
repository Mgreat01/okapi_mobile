import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //backgroundColor: Colors.blue,
        title: Text("Profil"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Container(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8.0,
                    children: [
                      Row(
                        children: [
                          Text("MZK"),
                          Container(
                              child: Text("VIP"),
                              margin: EdgeInsets.only(left: 10.0),
                              padding: EdgeInsets.only(right: 7.0,left: 7.0),
                              decoration: BoxDecoration(
                                color: Colors.deepOrange,
                                borderRadius: BorderRadius.circular(7.0),
                              ),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.phone),
                          Text("0853434985"),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.emoji_flags_sharp),
                          Text("DR congo")
                        ],
                      )

                    ],
                  )
              ],
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.tealAccent,Colors.lightBlueAccent]
              )
            ),
          ),
          Container(
            color: Colors.white70,
            padding: EdgeInsets.only(left: 20.0),
            alignment: Alignment.bottomLeft,
            child: Text("Informations personnelles",
            style: TextStyle(
              fontSize: 22.0,
              fontWeight: FontWeight.bold,
            )),
            margin: EdgeInsets.only(top: 10.0),
          ),
          Column(
            children: [
              InfoPerson(icon: Icons.phone, title: "Telephone",value: "097465278"),
              InfoPerson(icon: Icons.mail, title: "Email",value: "hshsnxsnxak@gdnlaaksxj"),
              InfoPerson(icon: Icons.person, title: "Surnom",value: "MZK",iconx: Icons.edit),
              InfoPerson(icon: Icons.person, title: "SEX",value: "homme",iconx: Icons.edit,),
            ],
          )
        ],
      ),
    );
  }

}

class InfoPerson extends StatelessWidget {

   final String title;

   final String? value;

   final IconData? icon;

   final IconData? iconx;

   const InfoPerson({
    required this.title,
    required this.value,
    required this.icon,
    this.iconx
});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5.0),
      margin: EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon),
              Text(title!),
            ],
          ),
          Row(
            children: [
              Text(value!),
              Icon(iconx),
            ],
          ),
        ],
      ),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(4.0),
        border: Border(
          bottom: BorderSide(
            color: Colors.black,
           // strokeAlign: BorderSide.strokeAlignCenter,
          )
        )
      )
    );
  }
}