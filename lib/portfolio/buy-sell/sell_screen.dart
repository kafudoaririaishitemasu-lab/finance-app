import 'package:flutter/material.dart';

class SellingScreen extends StatefulWidget {
  final String name;
  SellingScreen(this.name);

  @override
  State<SellingScreen> createState() => _SellingScreenState();
}

class _SellingScreenState extends State<SellingScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Selling ${widget.name}'),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        'SHARES OF ${widget.name}',
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.blue
                      ),
                    ),
                    Container(
                      width: 100,
                      child: TextField(
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              style: BorderStyle.none
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                style: BorderStyle.none
                            ),
                          ),
                        ),
                        cursorColor: Colors.blue,
                      ),
                    )
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 1,
                  color: Colors.black38,
                  margin: EdgeInsets.only(top: 8.0,bottom: 16.0),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        'MKT PRICE',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue
                      ),
                    ),
                    Text(
                        '\$180',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  height: 1,
                  color: Colors.black38,
                  margin: EdgeInsets.only(top: 8.0,bottom: 16.0),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'EST CREDIT',
                      style: TextStyle(
                      ),
                    ),
                    Text(
                      '\$9540.0',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 100),
                ElevatedButton(
          
                  onPressed: () {},
                  child: Text(''
                      'Trade',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    surfaceTintColor: Colors.white,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.black,
                    minimumSize: Size(350, 50),
                  ),
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
    );
  }
}