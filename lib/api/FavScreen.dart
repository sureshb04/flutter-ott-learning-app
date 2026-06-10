import 'package:flutter/material.dart';
import 'package:task/api/Repo.dart';

import 'FavItems.dart';


class FavScreen extends StatefulWidget {
  @override
  _PhotosFavScreenState createState() => _PhotosFavScreenState();
}

class _PhotosFavScreenState extends State<FavScreen> {
  final _repository = PhotosRepository();
  late Future<List<Photo>> _futurePhotos;
  final Set<int> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _futurePhotos = _repository.fetchPhotos();

  }

  void _toggleFavorite(int id) {
    setState(() {  _favoriteIds.add(id);
      if (_favoriteIds.contains(id)) {
        _favoriteIds.remove(id);
      } else {
        _favoriteIds.add(id);
      }
    });
  }

  bool _isFavorite(int id) => _favoriteIds.contains(id);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Center(child: Text('Favorites')),
      ),
      body: Center(
        child: FutureBuilder<List<Photo>>(
          future: _futurePhotos,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final photo = snapshot.data![index];
                  final isFavorite = _isFavorite(photo.id);

                  return ListTile(
                    leading: Image.network(photo.thumbnailUrl),
                    title: Text(photo.title),

                    );
                },
              );
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            }
            return CircularProgressIndicator();
          },
        ),
      ),
    );
  }
}
