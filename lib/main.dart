import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home:MyApp(data:23025) ,));
}

class MyApp extends StatelessWidget {

  final int data;
  final String name;


  const MyApp({
    super.key,
    this.data = 13,
    this.name = ""
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text('Pertemuan4'),
      ),
      body:NumberScreen(

      )
    );
  }
}


class NumberScreen extends StatefulWidget {
  const NumberScreen({super.key});

  @override
  State<NumberScreen> createState() => _NumberScreenState();
}

class _NumberScreenState extends State<NumberScreen> {
  String name = 'Gelas Putih';
  String photo = 'https://picsum.photos/200/300';
  int qty = 0;
  int price = 2000000;
  int get totalPrice => qty * price;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                  children: [
                    Expanded(
                      flex: 20,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            name,
                            style: TextStyle(fontSize: 14, fontWeight: .bold),
                          ),
                          Image.network(
                            photo,
                            width: 150,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                          Text(
                            totalPrice.toString(),
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Row(
                        children: [
                           IconButton(
                            icon: Icon(Icons.remove),
                            onPressed: (){
                              setState(() {
                               if (qty >0) {qty--;} 
                              });
                            }
                          ),
                          Text(qty.toString()),
                          IconButton(
                            icon: Icon(Icons.add),
                            onPressed: (){
                              setState(() {
                                qty++;
                              });
                            }
                          )
                        ],
                      )
                    )
                   ],    
              ),
            ), 
          ),  
        ],
      ),
    );
  }
}