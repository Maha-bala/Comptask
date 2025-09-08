import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:task/profilepage.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  TextEditingController ctr=TextEditingController();
  TextEditingController ctr2=TextEditingController();

  File? file;
  FilePickerResult? result;

  Future<void> fileupload() async
  {

    String? selectedDirectory = await FilePicker.platform.getDirectoryPath();

    if (selectedDirectory == null) {
      print('No directory selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("User details")),
        backgroundColor: Colors.grey,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
        
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
              decoration: InputDecoration(
              hintText: "Enter your email",
                      labelText: "Email",
                      prefixIcon: Icon(Icons.mail),
                      border: OutlineInputBorder()
                    ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
              decoration: InputDecoration(
              hintText: "Enter your name",
              labelText: "Name",
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder()
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctr,
                onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2101));
                if (pickedDate != null) {
                  ctr.text = pickedDate.toLocal().toString().split(' ')[0];
                }},
        
              decoration: InputDecoration(
                  hintText: "Enter your D.O.B",
                labelText: "Date of Birth",
                prefixIcon: Icon(Icons.date_range),
                border: OutlineInputBorder()
        
                ),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctr2,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101));
                  if (pickedDate != null) {
                    ctr2.text = pickedDate.toLocal().toString().split(' ')[0];
                  }},
                decoration: InputDecoration(
                hintText: "Year of graduate",
                labelText: "Graduate",
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder()
                ),
                ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                decoration: InputDecoration(
                hintText: "College name",
                labelText: "College",
                prefixIcon: Icon(Icons.grade),
                border: OutlineInputBorder()
                ),
                ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                decoration: InputDecoration(
                hintText: "Fields of interest",
                labelText: "Fields",
                prefixIcon: Icon(Icons.text_fields),
                border: OutlineInputBorder()
                  ),
                  ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: "Mobile number",
                  labelText: "mobile",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone)
                ),
              ),
            ),
            GestureDetector(
              onTap: ()
              {
                fileupload();
              },
              child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.yellow
                ),
              ),
            ),
        
            ElevatedButton(onPressed: ()
            {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Profilepage()));
            }, child: Text("Submit")),
        
              ],
        ),
      ),
    );
  }
}
