import 'package:flutter/material.dart';

class Trade extends StatefulWidget {
  @override
  State<Trade> createState() => _TradeState();
}

class _TradeState extends State<Trade> {
  String selectedValue = "AAA002";

  final List<Map<String, dynamic>> orders = [
    {"Time": "08:35:31", "Client": "AAA001", "Ticker": "RELIANCE", "Side": "Buy", "Product": "CNC", "Qty": "50/100", "Price": "220.50"},
    {"Time": "09:14:45", "Client": "AAA003", "Ticker": "MRF", "Side": "Buy", "Product": "NRML","Qty": "10/20", "Price": "4000.00"},
    {"Time": "01:14:11","Client": "AAA002","Ticker": "ASIANPAINT","Side": "Buy","Product": "NRML","Qty": "10/30", "Price": "1700.60"},
    {"Time": "11:45:31", "Client": "AAA002","Ticker": "TATAINVEST","Side": "Sell","Product": "INTRADAY","Qty": "10/10","Price": "5400.10"},
  ];

  final List<String> customList = [
    "AAA001",
    "AAA002", 
    "AAA003"
  ];

  List<String> selectedTags = ["RELIANCE", "ASIANPAINT",];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text("Open Orders"),
              Spacer(),
              InkWell(
                onTap: (){},
                child: Column(
                  children: [
                    Icon(Icons.file_download_outlined, color: Colors.blue,),
                    Text("Download",style: TextStyle(fontSize: 10, color: Colors.blue),)
                  ],
                ),
              )
            ],
          ),
        )
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search stock, future, option or index",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15)
                  ),
                ),
              ),
            ),
          
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  DropdownButton<String>(
                value: selectedValue,
                items:customList.map((e) => DropdownMenuItem(child: Text(e), value: e)) .toList(),
                onChanged: (val) {
                  setState((){
                    selectedValue = val!;
                  });
                },
              ),  
                  Spacer(),
                  SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: Row(
                      children: [
                        Icon(Icons.block, color: Colors.white,),
                        SizedBox(width: 8,),
                        Text("Clear All",style: TextStyle(color: Colors.white),),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),         

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Wrap(
            spacing: 10,
            children: selectedTags.map((tag) {
              return Container(
                height: 35,
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(tag),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTags.remove(tag);
                        });
                      },
                      child: Icon(Icons.close, size: 18),
                    ),
                  ],
                ),
              );
            }).toList(),
                    ),
          ),
            SizedBox(height: 15,), 
            Card(
              child: LayoutBuilder(
                builder: (context, constraints) {
                return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: constraints.maxWidth),
                child: DataTable(
                  columns: [
                    DataColumn(label: Row(
                      children: [                      
                        Text('Time'),
                        SizedBox(width: 5,),
                        Text('\u21F5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),                                      
                        Icon(Icons.filter_alt_outlined,size: 18,)
                      ],
                    )),
                    DataColumn(label: Row(
                      children: [
                        Text('Client'),
                         SizedBox(width: 5,),
                        Text('\u21F5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),                                      
                        
                      ],
                    )),
                    DataColumn(label: Text('Ticker')),
                    DataColumn(label: Row(
                      children: [
                        Text('Side'),                                                           
                        Icon(Icons.filter_alt_outlined,size: 18,)
                      ],
                    )),
                    DataColumn(label: Row(
                      children: [
                        Text('Product'),
                         SizedBox(width: 5,),
                        Text('\u21F5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),                                      
                        Icon(Icons.filter_alt_outlined,size: 18,)
                      ],
                    )),
                    DataColumn(label: Row(
                      children: [
                        Text('Qty (Executed/Total)'),
                         SizedBox(width: 5,),
                        Text('\u21F5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),                                      
                       
                      ],
                    )),
                    DataColumn(label: Row(
                      children: [
                        Text('Price'),
                         SizedBox(width: 5,),
                        Text('\u21F5', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),),                                      
                        
                      ],
                    )),
                    DataColumn(label: Text('Actions')),
                  ],
                  rows: orders.map((order) {
                    return DataRow(cells: [
                      DataCell(Text(order["Time"])),
                      DataCell(Text(order["Client"])),
                      DataCell(Text(order["Ticker"])),
                      DataCell(Text(order["Side"])),
                      DataCell(Text(order["Product"])),
                      DataCell(Text(order["Qty"])),
                      DataCell(Text(order["Price"])),
                      DataCell(IconButton(
                        icon: Icon(Icons.more_vert),
                        onPressed: () {},
                      )),
                    ]);
                  }).toList(),
                )
              )
                );
                }
              ),
            ),            
          ],
        ),
      ),
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(onPressed: () {}, child: Row(
            children: [
              Icon(Icons.arrow_back_ios),
              Text("Previous"),
            ],
          )),
          SizedBox(width: 16),
          Text("Page 1"),
          SizedBox(width: 16),
          TextButton(onPressed: () {}, child: Row(
            children: [
              Text("Next"),
              Icon(Icons.arrow_forward_ios_rounded)
            ],
          )),
        ],
      ),
    );
  }
}
