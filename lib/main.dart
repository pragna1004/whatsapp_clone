import 'package:flutter/material.dart';
void main(){
  runApp(my());
}
class my extends StatefulWidget {
  const my({super.key});

  @override
  State<my> createState() => _myState();
}

class _myState extends State<my> {
  List<bool> s=[false,false,false,false,false];
  List<bool> p=[false,false,false,false,false];

  @override
  Widget build(BuildContext context) {
    List<String> b=["Kamal Hassan","Modi","KCR","Petu","Floxynoxynehelifilifkated"];
    List<String> d=["8:08","11:11","10/01/2026","12/08/2012","28/01/2007"];

    return MaterialApp(
      debugShowCheckedModeBanner:false,
      home:Scaffold(
        backgroundColor: Colors.white,
        appBar:AppBar(
          backgroundColor: Colors.white,
          toolbarHeight:100,
          flexibleSpace: SafeArea(
            child: Column(
              children: [
                Row(

                  children: [
                    Text(" WhatsApp",
                      style:TextStyle(fontWeight:FontWeight.bold,color:Colors.green[500],fontSize:25),
                    ),
                    SizedBox(width:MediaQuery.of(context).size.width<400?MediaQuery.of(context).size.width/6+15.5:MediaQuery.of(context).size.width/3.3+1),
                    Container(
                        width:150,
                        child:Row(
                            children:[
                              SizedBox(width: 6,),
                              IconButton(onPressed: (){}, icon: Icon(Icons.qr_code_scanner)),
                              IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt_outlined)),
                              IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
                            ]
                        )
                    )

                  ],

                ),
                Container(
                  width:double.infinity,
                  height:38,
                  decoration:BoxDecoration(
                    color:Colors.grey[300],
                    borderRadius:BorderRadius.circular(200),

                  ),
                  child:Padding(
                    padding: const EdgeInsets.fromLTRB(0,2,0,3),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        border:InputBorder.none,
                        hintText:"Ask Meta AI or Search"
                      ),
                      onTap:(){},
                    ),
                  )

                )
              ],
            ),
          ),

        ),
        body:ListView(

          scrollDirection:Axis.vertical,
          children: [
            Container(
              width: double.infinity,
              height: 25,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 2, 0, 0),
                child: ListView(
                  scrollDirection:Axis.horizontal,
                  children: [
                    GestureDetector(
                      onTap:(){
                        setState(() {
                          s[0]=!s[0];
                          for (int i=0;i<s.length;i++){
                            if (i!=0){
                              s[i]=false;
                            }
                          }
                        }


                        );
                      },
                      child: Container(
                        height:20,
                        width:35,
                        child:Center(child: Text("All")),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(80),
                          color:s[0]?Colors.green[100]:Colors.white,
                            boxShadow: [BoxShadow(
                              spreadRadius:0.25,
                              color:Colors.black,
                            )]
                        ),
                      ),
                    ),
                  SizedBox(
                    width:10,
                  ),
                  GestureDetector(
                    onTap: (){
                      setState(() {
                        s[1]=!s[1];
                        for (int i=0;i<s.length;i++){
                          if (i!=1){
                            s[i]=false;
                          }
                        }
                      });
                    },
                    child: Container(
                        height:20,
                        width:60,
                        child:Center(child: Text("Unread")),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(80),
                          color:s[1]?Colors.green[100]:Colors.white,
                            boxShadow: [BoxShadow(
                              spreadRadius:0.25,
                              color:Colors.black,
                            )]
                        )
                    ),
                  ),
                    SizedBox(
                      width:10,
                    ),
                    GestureDetector(
                      onTap:(){
                        setState(() {
                          s[2]=!s[2];
                          for (int i=0;i<s.length;i++){
                            if (i!=2){
                              s[i]=false;
                            }
                          }
                        }


                        );
                      },
                      child: Container(
                        height:20,
                        width:75,
                        child:Center(child: Text("Favourites")),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(80),
                          color:s[2]?Colors.green[100]:Colors.white,
                          boxShadow: [BoxShadow(
                            spreadRadius:0.25,
                            color:Colors.black,
                          )]
                        )

                      ),
                    ),
                    SizedBox(
                      width:10
                    ),
                    GestureDetector(
                        onTap: (){
                          setState(() {
                            s[3]=!s[3];
                            for (int i=0;i<s.length;i++){
                              if(i!=3){
                                s[i]=false;
                              }
                            }
                          });


                      },
                      child: Container(
                          height:20,
                          width:62,
                          child:Center(child: Text("Groups",
                          style:TextStyle(fontSize: 12.5))
                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(80),
                              color:s[3]?Colors.green[100]:Colors.white,
                              boxShadow: [BoxShadow(
                                spreadRadius:0.25,
                                color:Colors.black,
                              )]
                          )
                      ),
                    ),
                    SizedBox(
                      width:10,
                    ),
                    GestureDetector(
                      onTap: (){
                        setState(() {
                          s[4]=!s[4];
                          for (int i=0;i<s.length;i++){
                            if(i!=4){
                              s[i]=false;
                            }
                          }
                        });
                      },
                      child: Container(
                          height:20,
                          width:25,
                          child:Center(child: Text("+",
                              style:TextStyle(fontSize: 12.5))
                          ),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(80),
                              color:s[4]?Colors.green[100]:Colors.white,
                              boxShadow: [BoxShadow(
                                spreadRadius:0.25,
                                color:Colors.black,
                              )]
                          )
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                SizedBox(
                  width:5,
                ),
                CircleAvatar(radius: 25,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.archive_outlined,color:Colors.grey[600],)),
                SizedBox(
                  width:15,
                ),
                Text("Archieved",style: TextStyle(fontSize:15,fontWeight: FontWeight.bold,color:Colors.grey[600]),)
              ],
            ),
            SizedBox(
              height:8.5,
            ),
            Row(
              children: [
                SizedBox(
                  width:10,
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.brown,
                  backgroundImage: AssetImage("assets/pofile7.jpg"),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Row(
                    children:[
                      SizedBox(
                        width:10,
                      ),
                      Text("Kamal Hassan",style:TextStyle(color:Colors.black87,fontSize:15)),
                      SizedBox(
                        width:157
                      ),
                      Text("  8:08",style: TextStyle(
                        fontSize: 12,
                      ),)
                    ]
                  ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text("sarele ",style: TextStyle(
                          fontSize: 14,

                          color: Colors.grey[700],
                        ),),
                        SizedBox(
                          width: 230,
                        )
                      ],
                    )

                  ],
                )
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                SizedBox(
                  width:10,
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.brown,
                  backgroundImage: AssetImage("assets/profile1.jpg"),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [Row(
                      children:[
                        SizedBox(
                          width:10,
                        ),
                        Text(b[1],style:TextStyle(color:Colors.black87,fontSize:15)),
                        SizedBox(
                            width:220
                        ),
                        Text(d[1],style: TextStyle(
                          fontSize: 12,
                        ),)
                      ]
                  ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text("sarele ",style: TextStyle(
                          fontSize: 14,

                          color: Colors.grey[700],
                        ),),
                        SizedBox(
                          width: 230,
                        )
                      ],
                    )

                  ],
                )
              ],
            )




          ],
        ),
          bottomNavigationBar: NavigationBar(
            backgroundColor: Colors.white,
              destinations: [
              IconButton(
                onPressed: (){},
                icon: Badge(
                  child: Icon(Icons.share),
                  label: Text("1"),
                  backgroundColor: Colors.green,

                ),
              ),


          ]),
      ),
    );
  }
}
