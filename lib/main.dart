import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() => (runApp(MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyWidget());
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    super.initState();
    fectdata();
  }


  List data = [];
  Future<void> fectdata() async {
    final res = await http.get(Uri.parse("http://localhost:8080/get"));
    try{
        if(res.statusCode==200){
             print(res.statusCode);
      print(res.body.toString());
      setState(() {
        data = json.decode(res.body);
      });}

    }catch(e){
        print("error:$e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'Hello World',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body:ListView.builder(
        
        itemCount: data.length,
        itemBuilder: (context,index){
            return ListTile(
                 leading: CircleAvatar(
    
                    backgroundImage:MemoryImage(base64Decode(data[index]['image'])),
                    radius:30,
                 ),
                title: Text(data[index]['name'],style: TextStyle(color: Colors.black),),
                subtitle:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text(data[index]['email'],style: TextStyle(color: Colors.black),),
                        Text(data[index]['email'],style: TextStyle(color: Colors.black),),
                        Text("roll:${data[index]['roll']}",style:TextStyle(color: Colors.black),),
                    ],
                ),
            );
        }
        ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Abou onces'),
            ),
            ListTile(leading: Icon(Icons.call), title: Text('Call')),
            Divider(height: 4, color: Colors.yellow),
          ],
        ),
      ),
    );
  }
}
