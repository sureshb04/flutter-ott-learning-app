import 'package:cast/device.dart';
import 'package:cast/discovery_service.dart';
import 'package:cast/session.dart';
import 'package:cast/session_manager.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String video;

  const VideoPlayerScreen({Key? key, required this.video}) : super(key: key);

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  late VideoPlayerController _controller;
  bool _isPlaying = false;
  Duration _totalDuration = Duration.zero;
  Duration _position = Duration.zero;
  Future<List<CastDevice>>? _future;

  @override
  void initState() {
    super.initState();
    FirebaseAnalytics.instance.logEvent(name: "videoplayer_screen");
    _controller = VideoPlayerController.network(widget.video)
      ..initialize().then((_) {
        setState(() {
          _totalDuration = _controller.value.duration;
        });
      })
      ..addListener(() {
        setState(() {
          _position = _controller.value.position;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget getDailog() {
    return Dialog(
      child: Container(
        height: 300.0,
        width: 360.0,
        color: Colors.white,
        child: FutureBuilder(
          future: CastDiscoveryService().search(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error.toString()}',
                ),
              );
            } else if (!snapshot.hasData) {
              return Column(
                children: [
                  Text("Searching for Devices"),
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                ],
              );
            }

            if (snapshot.data!.isEmpty) {
              return const Column(
                children: [
                  Center(
                    child: Text(
                      'No Chromecast found',
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: snapshot.data!.map((device) {
                return ListTile(
                  title: Text(device.name),
                  onTap: () {
                    print('url ${widget.video}');
                    _connectAndPlayMedia(context, device,widget.video);
                    // Call the method to connect and play media
                  },
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }

  Future<void> _connectAndPlayMedia(BuildContext context, CastDevice object,String Videolink) async {
    final session = await CastSessionManager().startSession(object);

    session.stateStream.listen((state) {
      // if (state == CastSessionState.connected) {
      //  final snackBar = SnackBar(content: Text('Connected'));
      //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
      // }
    });

    var index = 0;

    session.messageStream.listen((message) {
      index += 1;

      print('receive message: $message');

      if (index == 2) {
        Future.delayed(Duration(seconds: 5)).then((x) {
          _sendMessagePlayVideo(session,Videolink);
        });
      }
    });

    session.sendMessage(CastSession.kNamespaceReceiver, {
      'type': 'LAUNCH',
      'appId': 'CC1AD845', // set the appId of your app here
    });
  }

  void _sendMessagePlayVideo(CastSession session,String Videolink) {
    print('_sendMessagePlayVideo');

    var message = {
      // Here you can plug an URL to any mp4, webm, mp3, or jpg file with the proper contentType.
      //'contentId': 'http://commondatastorage.googleapis.com/gtv-videos-bucket/big_buck_bunny_1080p.mp4',
      'contentId': Videolink,
      'contentType': 'video/mp4',
      'streamType': 'BUFFERED', // or LIVE

      // Title and cover displayed while buffering
      'metadata': {
        'type': 0,
        'metadataType': 0,
        'title': "Big Buck Bunny kk",
        'images': [
          {'url': 'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/images/BigBuckBunny.jpg'}
        ]
      }
    };

    //session.sendMessage(CastSession.kNamespaceMedia, message);
    session.sendMessage(CastSession.kNamespaceMedia, {
      'type': 'LOAD',
      'autoPlay': true,
      'currentTime': 0,
      'media': message,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Center(child: Text("Video Player")),
      ),
      body: Stack(
        children: [
          Center(
            child: _controller.value.isInitialized
                ? AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: Stack(
                children: [
                  VideoPlayer(_controller),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.black.withOpacity(0),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Duration currentPosition =
                                        _controller.value.position;
                                    Duration targetPosition =
                                        currentPosition -
                                            const Duration(seconds: 5);
                                    _controller.seekTo(targetPosition);
                                  },
                                  child: const Icon(
                                    Icons.skip_previous,
                                    color: Colors.white,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _isPlaying = !_isPlaying;
                                    });
                                    if (_isPlaying) {
                                      _controller.play();
                                    } else {
                                      _controller.pause();
                                    }
                                  },
                                  icon: SizedBox(
                                    width: 50.0,
                                    height: 50.0,
                                    child: Icon(
                                      _isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      size: 25.0,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return getDailog();
                                      },
                                    );
                                  },
                                  icon: SizedBox(
                                    child: Icon(
                                      Icons.cast,
                                      size: 25.0,
                                      color: Colors.amberAccent,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Duration currentPosition =
                                        _controller.value.position;
                                    Duration targetPosition =
                                        currentPosition +
                                            const Duration(seconds: 5);
                                    _controller.seekTo(targetPosition);
                                  },
                                  child: const Icon(
                                    Icons.skip_next,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${_formatDuration(_position)} / ${_formatDuration(_totalDuration)}',
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.white),
                                ),
                              ],
                            ),
                            Slider(
                              value: _position.inSeconds.toDouble(),
                              min: 0,
                              max: _totalDuration.inSeconds.toDouble(),
                              onChanged: (value) {
                                setState(() {
                                  _controller.seekTo(
                                      Duration(seconds: value.toInt()));
                                });
                              },
                              activeColor: Colors.white60,
                              inactiveColor: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
                : CircularProgressIndicator(),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    return duration.toString().split('.').first.padLeft(8, "0");
  }
}
