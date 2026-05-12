import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref extends StatefulWidget {
  const SharedPref({super.key});

  @override
  State<SharedPref> createState() => _SharedprefState();
}

class _SharedprefState extends State<SharedPref> {
  String? name;
  TextEditingController nameController = TextEditingController();

  SharedPreferences? pref;

  void getValueFromPref() async{
    pref= await SharedPreferences.getInstance();
    setState(() {
      name= pref!.getString("name") ?? "";
    });
  }

  void setValueFromPref() async{
    pref = await SharedPreferences.getInstance();
    pref!.setString("name", nameController.text);
  }

  @override
  void initState() {
    super.initState();
    getValueFromPref();
  }

  @override
  Widget build(BuildContext context) {



    return Scaffold(
      appBar: AppBar(
        title: Text("Hello"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Hi your previous data was $name") ,
            TextField(
              controller: nameController,
            ),
            SizedBox(height: 11,),
            ElevatedButton(onPressed: (){
              setValueFromPref();
            },child: Text("Save")
            )
          ],
        ),
      ),
    );
  }
}
