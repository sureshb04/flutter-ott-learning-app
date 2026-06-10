
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:task/api/FavScreen.dart';
import 'package:task/main.dart';
import 'detailspage.dart';
import 'movedetails.dart';
class page2 extends StatelessWidget{
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  List<details> movieList = [
    details(Image: 'assests/Images/AAA.png', name: "ala vaikunthapurramuloo", back: 'assests/Images/BACK-AA.png',
        detail: 'At a party thrown at their house, Yasu witnesses Bantu and Ammu kissing each other. Bantu is ousted out of the house by Valmiki while Ammus engagement with Raj is cancelled. Naidu uses the situation to his advantage by kidnapping and threatening to kill Nandu unless Ramachandra gives away the shares to Paidithalli',
        castcrew: 'assests/Images/CAST-AAA.png', movieurl: 'http://commondatastorage.googleapis.com/gtv-videos-bucket/big_buck_bunny_1080p.mp4'),
    details(Image: 'assests/Images/jai bhim.png', name: "Jia bhim", back: 'assests/Images/BACK-JAI.png',
        detail: '', castcrew: 'assests/Images/CAST-JAI.png', movieurl: 'https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8'),
    details(Image: 'assests/Images/B2.png', name: "DarBar", back: 'assests/Images/BACK-DARBAR.png',
        detail: '', castcrew: 'assests/Images/CAST-DARBAR.png', movieurl: 'https://cph-p2p-msl.akamaized.net/hls/live/2000341/test/master.m3u8'),
    details(Image: 'assests/Images/A6.png', name: "Master", back: 'assests/Images/BACK-MASTER.png',
        detail: '', castcrew: 'assests/Images/CAST-MASTER.png', movieurl: 'https://dash.akamaized.net/akamai/bbb_30fps/bbb_30fps.mpd'),
    details(Image: 'assests/Images/b4.png', name: "Raees", back: 'assests/Images/BACK-RAEES.png',
        detail: '', castcrew: 'assests/Images/CAST-RAEES.png', movieurl: 'https://cdn.bitmovin.com/content/assets/art-of-motion-dash-hls-progressive/mpds/f08e80da-bf1d-4e3d-8899-f0f6155f6efa.mpd'),
    details(Image: 'assests/Images/RRR.png', name: "RRR", back: 'assests/Images/BACK-RR.png',
        detail: '', castcrew: 'assests/Images/CAST-RRR.png', movieurl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
    details(Image: 'assests/Images/URI.png', name: "URI", back: 'assests/Images/BACK-URI.png',
        detail: '', castcrew: 'assests/Images/CAST-URI.png', movieurl: 'https://cph-p2p-msl.akamaized.net/hls/live/2000341/test/master.m3u8'),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            title: Center(child: Text('Indian Movies')),
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: (){
                Navigator.pop(context);
              },
              color: Colors.red,
            ),
          ),
          body:Container(
            child:GridView.builder(
              scrollDirection: Axis.vertical,
                itemCount: movieList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 4.0,
                  mainAxisSpacing: 4.0,
                ),
                itemBuilder: (context, int index){
                  return Container(
                    margin: EdgeInsets.all(2),
                    child: GestureDetector(
                      onDoubleTap: (){
                        Navigator.push(context,MaterialPageRoute(builder: (context) =>
                            play(
                                movieImage: movieList[index].back,
                                name:movieList[index].name,
                              cast:movieList[index].castcrew, video:movieList[index].movieurl),
                        ));
                        FirebaseAnalytics.instance.logEvent(name: "movie_details _screen");
                      },
                      child: Image.asset(
                        movieList[index].Image,
                        height:double.infinity,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                }
            ),
          ),

            bottomNavigationBar: BottomAppBar( //bottom navigation bar on scaffold
            color:Colors.black,
    child: Row(

    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: <Widget>[
           IconButton(icon: Icon(Icons.home, color: Colors.red,), onPressed: () {},),
              IconButton(icon: Icon(Icons.play_circle, color: Colors.red,), onPressed: () {},),
                  IconButton(icon: Icon(Icons.favorite, color: Colors.red,), onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                        builder: (BuildContext context) =>
                       FavScreen(),
                        )
                    );
                  },
                  ),
                     IconButton(icon: Icon(Icons.menu, color: Colors.red,), onPressed: () {},),
     ],
    )
    )
        )
    );
  }
}
