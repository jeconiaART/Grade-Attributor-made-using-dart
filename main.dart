import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: studentGrade(),
    ),
  );
}

class studentGrade extends StatefulWidget 
{
  const studentGrade({super.key});

  @override
  State<studentGrade> createState() => _studentGradeState();
}

class _studentGradeState extends State<studentGrade>
{
  final controller1 = TextEditingController();
  String result = "";

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
     appBar: AppBar (
      title: Align (
        alignment: Alignment.center,
        child:Text("Grade Calculator",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),),
      ),
     ),
     body: Center(
      child: Padding(
        padding: const EdgeInsets.all(25.0),

      
      child: Column (
      children: [
        TextFormField(
          decoration: const InputDecoration(
            border: UnderlineInputBorder(),
            labelText: "Enter Marks",
          ),
          controller: controller1,
        ),
           SizedBox(height: 20),
        ElevatedButton(onPressed:() {
          String score = controller1.text;
          double  num = double.parse(score);

         if (num >= 0 && num < 40) {
      setState(() {
        result = "Your grade is F";
      });
    } 
    else if (num >= 40 && num < 50) {
      setState(() {
        result = "Your grade is D";
      });
    } 
    else if (num >= 50 && num < 60) {
      setState(() {
        result = "Your grade is C";
      });
    } 
    else if (num >= 60 && num < 70) {
      setState(() {
        result = "Your grade is B";
      });
    } 
    else if (num >= 70 && num <= 100) {
      setState(() {
        result = "Your grade is A";
      });
    } 
    else {
       
      setState(() {
        result = "Invalid score";
      });
    }
  
            
        },
         child: Text("Calculate Grade"),
        
         ),
          SizedBox(height: 20),
    
         Text(result),
      ],
      ),
      ),
     ),
    );
  }
}