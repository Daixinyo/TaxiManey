import 'package:flutter/material.dart';
// import 'package:taximoney/taxi_money_home.dart';

void main() {
  runApp(const RecordMoney());
}

class RecordMoney extends StatefulWidget {
  const RecordMoney({super.key});

  @override
  State<RecordMoney> createState() => _RecordMoney();
}

class _RecordMoney extends State<RecordMoney> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      home: Scaffold(
        appBar: AppBar(
          title: Text("RecordMoney"),
          centerTitle: true,
          backgroundColor: Colors.red[100],
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            }, 
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
        ),
        body: Column(
          children: [
            Expanded(
             child: dayList(context),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  addDayButton(context),
                  clearAllButton(context)
                ],
              ),
            )
          ],
        ),
      ),
      
    );
    
  }
  
  final List<int> day = [];
  

  Widget dayList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount: day.length,
      itemBuilder: (BuildContext context, int index) {

        // int colorShow = 100 + index * 100;
        // int textShow = 100 + index * 100;
        String textShow = (100 + index * 100).toString();


        return InkWell(
          onTap: () {
            // 確認有點擊功能

          },
          highlightColor: Colors.blue[300],
          child: Stack(
            children: [
              Container(
                  height: 50,
                  decoration: BoxDecoration(
                  color: Colors.lime[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Day ${index.toString()}"),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: IconButton(
                    onPressed: () {
                      deleteDay(index);
                    },
                    icon: Icon(Icons.delete)
                    
                  ),
                ),
              ),
              Text(textShow)
            ],
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider()
    );
  }
  

  void deleteDay(int index) {
    setState(() {
      // day.removeAt(index);
      
    });
  }

  void addDay() {
    setState(() {
      day.add(1);
      
    });
    
  }

  void clearAllDay() {
    setState(() {

    });
  }

  Widget addDayButton(BuildContext context) {
    return ElevatedButton(
      onPressed: addDay, 
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green[500],
        foregroundColor: Colors.white
      ),
      child: Text("+Add"),
    );
  }

  Widget clearAllButton(BuildContext context) {
    return ElevatedButton(
      onPressed: clearAllDay, 
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red[500],
        foregroundColor: Colors.white,
      ),
      child: Text("Clear"),
    );
  }
}