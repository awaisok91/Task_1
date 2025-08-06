import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/contact_form_screen/contact_form_screen.dart';
import 'package:my_first_flutter_app/profile_screen/profile_screen.dart';

class InterestListScreen extends StatelessWidget {
  const InterestListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed:
                () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                ),
            icon: Icon(Icons.arrow_back),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(40.0),

        children: [
          ListTile(leading: Icon(Icons.sports_cricket), title: Text("Cricket")),
          ListTile(leading: Icon(Icons.code_outlined), title: Text("Coding")),
          ListTile(
            leading: Icon(Icons.travel_explore),
            title: Text("Travelling"),
          ),
          ListTile(leading: Icon(Icons.crop_sharp), title: Text("Farming")),
          ListTile(leading: Icon(Icons.school), title: Text("Studing")),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ContactFormScreen()),
          );
        },
        child: Icon(Icons.arrow_forward),
      ),
    );
  }
}
