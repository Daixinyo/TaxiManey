import 'package:flutter/material.dart';
import 'record_money.dart';

void main() {
  runApp(const InitialHome());
}

class InitialHome extends StatelessWidget {
  const InitialHome({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// class HomePage extends StatelessWidget {
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
  
}

class _HomePage extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              "TaxiMoney",
              style: TextStyle(
                fontSize: 40,
                foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 6
                ..color = Colors.teal
              ),
            ),
            Text(
              "TaxiMoney",
              style: TextStyle(
                fontSize: 40,
                // color: Colors.white,
                color: Colors.yellow[200],
              ),
            ),
            
          ],
        ),
        // leading: Icon(Icons.menu),
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: Scaffold.of(context).openDrawer, 
              icon: Icon(Icons.menu),
            );
          }
        ),
        centerTitle: true,
        backgroundColor: Colors.cyan[100],
      ),
      body: Center(
        child: Column(
          
        ),
      ),
      drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.cyan[100],
                ),
                child: Text("Hamburger Menu"),
              ),
              ListTile(
                title: Text("First"),
                selected: true,
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => RecordMoney()));
        },
        child: Icon(Icons.add),
      ),
    );
    
  }
}