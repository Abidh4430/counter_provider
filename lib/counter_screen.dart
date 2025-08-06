import 'package:counter_provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState()=> _CounterScreenState();

}

class _CounterScreenState extends State<CounterScreen>{

  @override
  Widget build(BuildContext context){
    final counterProvider=Provider.of<CounterProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Counter"),centerTitle: true,),
      body: Center(
        child: Column(
          children: [
            Text("${counterProvider.count}",style: TextStyle(fontSize: 25,color: Colors.black),),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton( onPressed: () { counterProvider.increment();
                 },
                child: Text("+"),),
                ElevatedButton( onPressed: () {counterProvider.decrement();
                 },
                child: Text("-"),)
              ],
            )
          ],
        ),
      ),
    );
  }
}