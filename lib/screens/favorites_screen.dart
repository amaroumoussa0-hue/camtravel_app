import 'package:flutter/material.dart';

import '../services/favorite_service.dart';

class FavoritesScreen
    extends StatefulWidget {

  const FavoritesScreen({
    super.key,
  });

  @override
  State<FavoritesScreen>
      createState() =>
          _FavoritesScreenState();
}

class _FavoritesScreenState
    extends State<FavoritesScreen> {

  List<String> favorites = [];

  @override
  void initState() {

    super.initState();

    loadFavorites();
  }

  Future<void>
      loadFavorites() async {

    final result =
        await FavoriteService
            .getFavorites();

    setState(() {

      favorites = result;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Favoriler",
        ),

        backgroundColor:
            Colors.red,

        foregroundColor:
            Colors.white,
      ),

      body: favorites.isEmpty

          ? const Center(

              child: Text(

                "Henüz favori yok ❤️",

                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )

          : ListView.builder(

              itemCount:
                  favorites.length,

              itemBuilder:
                  (context, index) {

                final item =
                    favorites[index];

                return Card(

                  margin:
                      const EdgeInsets.all(
                          12),

                  child: ListTile(

                    leading:
                        const Icon(

                      Icons.favorite,

                      color: Colors.red,
                    ),

                    title: Text(
                      item,
                    ),
                  ),
                );
              },
            ),
    );
  }
}