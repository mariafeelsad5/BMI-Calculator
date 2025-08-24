import 'package:flutter/material.dart';


class TestScreen extends StatefulWidget {
  const TestScreen({super.key});
  @override
  State<TestScreen> createState() => _TestScreenState();}


class _TestScreenState extends State<TestScreen> {
  int count=2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        height: double.infinity,
     child:  Row(
       mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MaterialButton(color:Colors.indigoAccent, onPressed: (){setState(() {
            count++;
          });},child:Text("+") ,),
          SizedBox()
        ],
      ),),
    );}}