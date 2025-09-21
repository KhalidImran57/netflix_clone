import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  final List<Map<String, String>> _movies = [
    {"title": "Stranger Things", "image": "assets/images/stranger.png"},
    {"title": "Money Heist", "image": "assets/images/money.png"},
    {"title": "Wednesday", "image": "assets/images/wednesday.png"},
    {"title": "Dark", "image": "assets/images/dark.png"},
    {"title": "Lucifer", "image": "assets/images/Lucifer.png"},
    {"title": "Squid Game", "image": "assets/images/squid.png"},
    {"title": "Extraction 2", "image": "assets/images/extraction.png"},
    {"title": "Rebel Moon", "image": "assets/images/rebel.png"},
    {"title": "All of Us Are Dead", "image": "assets/images/dead.png"},
    {"title": "Demon Slayer", "image": "assets/images/demon.png"},
    {"title": "Attack on Titan", "image": "assets/images/attack.png"},
    {"title": "Naruto", "image": "assets/images/naruto.png"},
    {"title": "One Piece", "image": "assets/images/one.png"},
  ];

  String _query = "";
  Map<String, String>? _selectedMovie;

  @override
  Widget build(BuildContext context) {
    final results = _movies
        .where((movie) =>
        movie["title"]!.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Search for a show, movie...",
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.search, color: Colors.white70),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(12),
            ),
            style: const TextStyle(color: Colors.white),
            onChanged: (value) {
              setState(() {
                _query = value;
                _selectedMovie = null;
              });
            },
          ),
        ),
      ),
      body: _query.isEmpty
          ? const Center(
        child: Text(
          "Search for movies, series or anime",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      )
          : _selectedMovie == null
          ? buildSearchList(results)
          : buildSelectedMovie(),
    );
  }

  Widget buildSearchList(List<Map<String, String>> results) {
    if (results.isEmpty) {
      return const Center(
        child: Text(
          "No results found",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      );
    }
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final movie = results[index];
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedMovie = movie;
            });
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              movie["title"]!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildSelectedMovie() {
    // Related movies (dummy 2–3 pick from list)
    final related = _movies.where((m) => m != _selectedMovie).take(3).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    _selectedMovie!["image"]!,
                    width: 120,
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedMovie!["title"]!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: const Text(
              "More Like This",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: related.length,
              itemBuilder: (context, index) {
                final movie = related[index];
                return Container(
                  width: 120,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          movie["image"]!,
                          width: 120,
                          height: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        movie["title"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
