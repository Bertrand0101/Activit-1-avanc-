import 'dart:math';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streaming App',
      home: MapremierePage(),
    );
  }
}

class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Icon(Icons.search),
        title: const Text("Vos émissions en streaming"),
        actions: const [
          Icon(Icons.list),
          SizedBox(width: 10),
        ],
      ),

      body: const Padding(
        padding: EdgeInsets.all(10),
        child: PartieGrilleImage(),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Accueil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Recherche",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}

class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),

        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AlbumStreaming(
                  tagStream: tagStream,
                  imageStream: imageStream,
                  nomStream: nomStream,
                  chaineRadio: chaineRadio,
                ),
              ),
            );
          },

          child: Column(
            children: [
              Expanded(
                child: Hero(
                  tag: tagStream,
                  child: Image.asset(
                    imageStream,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      nomStream,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      chaineRadio,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PartieGrilleImage extends StatelessWidget {
  const PartieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 180,
      minSpacing: 10,

      children: const [
        IdentificationStreaming(
          tagStream: "news",
          imageStream: "assets/images/news.jpg",
          nomStream: "Que des News",
          chaineRadio: "Radio 4",
        ),

        IdentificationStreaming(
          tagStream: "music",
          imageStream: "assets/images/music.jpg",
          nomStream: "Top Musique",
          chaineRadio: "Radio FM",
        ),

        IdentificationStreaming(
          tagStream: "sport",
          imageStream: "assets/images/sport.jpg",
          nomStream: "Sport Live",
          chaineRadio: "Sport Radio",
        ),

        IdentificationStreaming(
          tagStream: "culture",
          imageStream: "assets/images/culture.jpg",
          nomStream: "Culture Plus",
          chaineRadio: "Culture FM",
        ),
      ],
    );
  }
}

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    final Random random = Random();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(nomStream),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nomStream,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  chaineRadio,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Diffusions disponibles",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: 10,

              itemBuilder: (context, index) {
                int jour = random.nextInt(28) + 1;
                int duree = random.nextInt(60) + 1;

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),

                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.volume_up),
                    ),

                    title: Text(
                      "Diffusion ${index + 1}",
                    ),

                    subtitle: Text(
                      "$jour/10/2025",
                    ),

                    trailing: Text(
                      "$duree min",
                    ),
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
