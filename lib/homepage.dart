import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            Image.asset("assets/images/logo.png", height: 35),
            const SizedBox(width: 8),
            const Text(
              "Netflix",
              style: TextStyle(
                  color: Colors.red, fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.search, size: 28, color: Colors.white),
          SizedBox(width: 15),
          CircleAvatar(
            backgroundImage: AssetImage("assets/images/profile.jpg"),
            radius: 16,
          ),
          SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔥 Banner with overlay
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    "assets/images/squid.png",
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      const Text(
                        "Top Pick for You",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                  blurRadius: 8,
                                  color: Colors.black,
                                  offset: Offset(2, 2))
                            ]),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: const [
                              Icon(Icons.add, color: Colors.white),
                              Text("My List",
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 5),
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.play_arrow,
                                color: Colors.black),
                            label: const Text("Play",
                                style: TextStyle(color: Colors.black)),
                          ),
                          Column(
                            children: const [
                              Icon(Icons.info_outline, color: Colors.white),
                              Text("Info",
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            buildMovieRow(
              title: "Trending Now",
              movies: [
                "assets/images/stranger.png",
                "assets/images/money.png",
                "assets/images/squid.png",
                "assets/images/lupin.png",
                "assets/images/breaking.png",
              ],
              names: [
                "Stranger Things",
                "Money Heist",
                "Squid Game",
                "Lupin",
                "Breaking Bad",
              ],
            ),

            buildMovieRow(
              title: "Popular on Netflix",
              movies: [
                "assets/images/Lucifer.png",
                "assets/images/dark.png",
                "assets/images/wednesday.png",
                "assets/images/you.png",
                "assets/images/witcher.png",
              ],
              names: [
                "Lucifer",
                "Dark",
                "Wednesday",
                "You",
                "The Witcher",
              ],
            ),

            buildMovieRow(
              title: "New Releases",
              movies: [
                "assets/images/extraction.png",
                "assets/images/rebel.png",
                "assets/images/dead.png",
                "assets/images/glass.png",
                "assets/images/enola.png",
              ],
              names: [
                "Extraction 2",
                "Rebel Moon",
                "All of Us Are Dead",
                "Glass Onion",
                "Enola Holmes 2",
              ],
            ),

            buildMovieRow(
              title: "Top Rated",
              movies: [
                "assets/images/peaky.png",
                "assets/images/better.png",
                "assets/images/queen.png",
                "assets/images/narcos.png",
              ],
              names: [
                "Peaky Blinders",
                "Better Call Saul",
                "The Queen’s Gambit",
                "Narcos",
              ],
            ),

            buildMovieRow(
              title: "Anime",
              movies: [
                "assets/images/demon.png",
                "assets/images/death.png",
                "assets/images/attack.png",
                "assets/images/naruto.png",
                "assets/images/one.png",
              ],
              names: [
                "Demon Slayer",
                "Death Note",
                "Attack on Titan",
                "Naruto",
                "One Piece",
              ],
            ),

            buildMovieRow(
              title: "Action & Adventure",
              movies: [
                "assets/images/punisher.png",
                "assets/images/dare.png",
                "assets/images/arrow.png",
                "assets/images/fight.png",
              ],
              names: [
                "The Punisher",
                "Daredevil",
                "Arrow",
                "Fight Club",
              ],
            ),

            buildMovieRow(
              title: "Romance",
              movies: [
                "assets/images/boys.png",
                "assets/images/booth.png",
                "assets/images/bridge.png",
              ],
              names: [
                "To All The Boys",
                "The Kissing Booth",
                "Bridgerton",
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMovieRow({
    required String title,
    required List<String> movies,
    required List<String> names,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return Container(
                width: 120,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          movies[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      names[index],
                      style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
