import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.blueAccent,
        title: Text("Help & Support",style: TextStyle(color: Colors.white),),
      ),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          Text(
            "FAQs",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.0),
          ExpansionTile(
            title: Text("How to use the app?"),
            children: [Padding(padding: EdgeInsets.all(8.0), child: Text("Here is how to use the app..."))],
          ),
          ExpansionTile(
            title: Text("How to reset my password?"),
            children: [Padding(padding: EdgeInsets.all(8.0), child: Text("To reset your password, go to settings..."))],
          ),
          Divider(),
          ListTile(
            title: Text("Contact Us"),
            leading: Icon(Icons.phone),
            onTap: () {
              // Add functionality to contact
            },
          ),
          ListTile(
            title: Text("Email Support"),
            leading: Icon(Icons.email),
            onTap: () {
              // Add functionality to email
            },
          ),
        ],
      ),
    );
  }
}
