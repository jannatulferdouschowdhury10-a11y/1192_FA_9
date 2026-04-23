import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: IDCardScreen());
  }
}

class IDCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEDE7F6),
      body: Column(
        children: [
          //Top Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.blueGrey,
            child: SafeArea(
              child: Center(
                child: Text(
                  "Digital ID Card",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 40),

          //  ID Card
          Center(
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 320,
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    //  Profile Image
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey[200],
                      child: CircleAvatar(
                        radius: 35,
                        backgroundImage: NetworkImage(
                          "https://i.pravatar.cc/150?img=3",
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // Name
                    Text(
                      "Jannatul Ferdous Chowdhury",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    // Batch
                    Text(
                      "Batch: 63rd, Department of CSE",
                      style: TextStyle(color: Colors.grey[700]),
                    ),

                    Divider(height: 30),

                    //  Info Section
                    buildInfoRow(Icons.person, "ID: 0182310012101192"),
                    SizedBox(height: 10),
                    buildInfoRow(Icons.email, "Email: jf10@gmail.com"),
                    SizedBox(height: 10),
                    buildInfoRow(Icons.phone, "Phone: +8801700000000"),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //Reusable Widget
  Widget buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700]),
        SizedBox(width: 10),
        Text(text),
      ],
    );
  }
}
