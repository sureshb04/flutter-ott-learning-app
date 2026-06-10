
import 'package:flutter/material.dart';
import 'package:task/videoplayerscreen.dart';
class play extends StatelessWidget{
  late String movieImage;
  late String name;
  late String back;
  late String cast;
  late String video;
  play({required this.movieImage,required this.name,required this.cast,required this.video});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(movieImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(movieImage),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 150, left: 30),
                      child: Align(
                        alignment: Alignment.centerLeft,
                  child: Text(
                    'Movie:  ${name}',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ),
                ),
                Positioned(
                  bottom: 30,
                  left: 20,
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>VideoPlayerScreen(video: video)),
                          );
                        },
                        child: Text("Watch Now"),
                        style: ButtonStyle(
                          backgroundColor:  MaterialStateProperty.all<Color>(Colors.black87),
                        ),
                      ),
                      SizedBox(width: 20),
                      ElevatedButton(
                        onPressed: () {
                        },
                        child: Text("Record"),
                      style: ButtonStyle(
                      backgroundColor:  MaterialStateProperty.all<Color>(Colors.black87),
                      ),
                      ),
                      SizedBox(width: 20),
                      ElevatedButton(
                        onPressed: () {
                        },
                        child: Text("More"),
                       style: ButtonStyle(
                     backgroundColor:  MaterialStateProperty.all<Color>(Colors.black87),
                      ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back),
                    color: Colors.white,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ),
          Container(
            child: Text("Cast&CREW",textScaleFactor: 1.3,)
          ),
          Expanded(child:
          Align(
            alignment: Alignment.topCenter,
              child: SizedBox(
                height: 120,
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  itemCount: 30,
                  itemBuilder: (context,int index) =>
                      Container(
                        margin: EdgeInsets.all(6.0),
                       child: CircleAvatar(
                         radius: 60.0,
                        backgroundImage: AssetImage(cast),
                      ),
                ),
              ),
            )
           )
          ),
                    ],
                  ),
                );
              }
  }


