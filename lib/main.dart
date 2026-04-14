import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import "package:pama_bottom_bar/pama_bottom_bar.dart";

void main() {
  runApp(Myapp());
}

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  List<bool> k=[false,false,false,false,false];
  List<bool> _k=[false,false,false,false,false];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: Scaffold(

        bottomNavigationBar: NavigationBar(

          indicatorColor: Colors.green,
            backgroundColor: Colors.white,
            destinations: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 40),
              child: Badge(label: Column(
                children: [

                  Text("Share")
                ],
              ),backgroundColor: Colors.white,smallSize: 5,),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 40),
              child: Badge(label: Column(
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0,4,0,0),
                        child: Center(child: Image.asset("assets/wha.png",height: 25,color: Colors.green[700],)),
                      ),
                      Container(
                        width: 50,
                          height: 32,
                          decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.green[200]?.withOpacity(0.5),
                      ),),
                    ],
                  ),

                  Text("Share")
                ],
              ),backgroundColor: Colors.white,),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 40),
              child: Badge(label: Column(
                children: [
                  Icon(Icons.share),
                  Text("Share")
                ],
              ),backgroundColor: Colors.white,),
            )


        ]),
        backgroundColor: Colors.white,
        appBar: AppBar(

          backgroundColor: Colors.white,
          toolbarHeight: 100,

          flexibleSpace: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "WhatsApp",
            
                      style: TextStyle(color: Colors.green[500],
                          fontSize: 26,
                          fontWeight: FontWeight.bold),
                    ),
                      SizedBox(width: 135,),
            
                      IconButton(
                        onPressed: () {
                          //TODO
                        },
                        icon: Icon(Icons.qr_code_scanner),
                      ),
                      IconButton(
                        onPressed: () {
                          //TODO
                        },
                        icon: Icon(Icons.camera_alt_outlined),
                      ),
                      IconButton(
                        onPressed: () {
                          //TODO
                        },
                        icon: Icon(Icons.more_vert),
                      ),
            
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Container(
                        height: 40,
                        width: double.infinity,
            
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.8),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Ask Meta AI or Search",
                              hintStyle: TextStyle(fontSize: 15),
                              prefixIcon: Icon(Icons.search),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
            
            
                    ],
                  ),
                ),
              ],
            ),
          ),


        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Row(
                  children: [
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          k[0]=!k[0];
                          for(int i=0;i<k.length;i++){
                            if(i!=0){
                              k[i]=false;
                            }
                        }}
                        );
                      },
                      child: Container(
                        height: 22+10,
                        width: 30+10,
                        child: Center(child: Text("All",
                          style: TextStyle(
                            fontSize: 12,
                            color: k[0]?Colors.green[700]:Colors.black,
                          ),
                        )),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                      
                          color: k[0]?Colors.green[100]:Colors.white,
                          boxShadow: [
                            BoxShadow(spreadRadius: 0.25, color: Colors.black),
                          ],
                        ),
                      ),
                    ),SizedBox(width: 6),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          k[1]=!k[1];

                          for(int i=0;i<k.length-1;i++) {
                            if (i != 1) {
                              k[i] = false;
                            }
                          }
                        });


                      },
                      child: Container(
                        height: 22+10,
                        width: 55+10,
                        child: Center(child: Text("Unread",
                          style: TextStyle(
                            fontSize: 12,
                            color: k[1]?Colors.green[700]:Colors.black,
                          ),
                        )),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                      
                          color: k[1]?Colors.green[100]:Colors.white,
                          boxShadow: [
                            BoxShadow(spreadRadius: 0.25, color: Colors.black),
                          ],
                        ),
                      
                      ),
                    ),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          k[2]=!k[2];
                          for(int i=0;i<k.length;i++){
                            if(i!=2){
                              k[i]=false;
                            }
                          }}
                        );
                      },
                      child: Container(
                        height: 22+10,
                        width: 80-2+10,
                        child: Center(child: Text("Favourites",
                          style: TextStyle(
                            fontSize: 12,
                            color: k[2]?Colors.green[700]:Colors.black,
                          ),
                        )),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                      
                          color: k[2]?Colors.green[200]:Colors.white,
                          boxShadow: [
                            BoxShadow(spreadRadius: 0.25, color: Colors.black),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          k[3]=!k[3];
                          for(int i=0;i<k.length;i++){
                            if(i!=3){
                              k[i]=false;
                            }
                          }}
                        );
                      },
                      child: Container(
                        height: 22+10,
                        width: 60+10,
                        child: Center(child: Text("Groups",
                          style: TextStyle(
                            fontSize: 12,
                            color: k[3]?Colors.green[700]:Colors.black,
                          ),
                        )),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                      
                          color: k[3]?Colors.green[200]:Colors.white,
                          boxShadow: [
                            BoxShadow(spreadRadius: 0.25, color: Colors.black),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          k[4]=!k[4];
                          for(int i=0;i<k.length;i++){
                            if(i!=4){
                              k[i]=false;
                            }
                          }}
                        );
                      },
                      child: Container(
                        height: 22+10,
                        width: 24+10,
                        child: Center(child: Text("+",
                          style: TextStyle(
                            fontSize: 14,
                              color:k[4]?Colors.green[700]:Colors.black
                          ),
                        )),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                      
                          color: k[4]?Colors.green[200]:Colors.white,
                          boxShadow: [
                            BoxShadow(spreadRadius: 0.25, color: Colors.black),
                          ],
                        ),
                      ),
                    ),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 12.0),
                      child: Icon(Icons.archive_outlined,size: 30-2,color: Colors.grey[700],),
                    ),
                    Text("    Archived",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[700],
                    ),)
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage("assets/profile1.jpg"),
                    ),

                  ],
                ),
              )



            ],
          ),
        )
      ),
    );
  }
}
