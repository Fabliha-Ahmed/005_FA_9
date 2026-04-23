import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IdCard(),
    );
  }
}

class IdCard extends StatelessWidget {
  const IdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Digital ID Card",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff4b4c4d),
      ),
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xffeeebeb),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.only(top: 30),
          height: 400,
          width: 300,
          child: Column(
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  "https://static.vecteezy.com/system/resources/thumbnails/032/176/191/small_2x/business-avatar-profile-black-icon-man-of-user-symbol-in-trendy-flat-style-isolated-on-male-profile-people-diverse-face-for-social-network-or-web-vector.jpg",
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Fabliha Ahmed Fami",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text("Batch 63rd, Department of CSE"),
              const SizedBox(height: 10),
              const Divider(),
              const SizedBox(height: 10),

              Row(
                children: const [
                  SizedBox(width: 30),
                  Icon(Icons.account_circle),
                  SizedBox(width: 10),
                  Text(
                    "ID: 0182410012101005",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: const [
                  SizedBox(width: 30),
                  Icon(Icons.email),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Email :", style: TextStyle(fontSize: 18)),
                      Text(
                        "fablihaahmed767@gmail.com",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: const [
                  SizedBox(width: 30),
                  Icon(Icons.phone),
                  SizedBox(width: 10),
                  Text(
                    "Phone : 01311065937",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}