// lib/main.dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

/// 📚 Comics Reader App (Indian Authors)
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comics Reader - Navigation Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/comics': (context) => const ComicsListScreen(),
        '/details': (context) => const ComicDetailsScreen(),
      },
    );
  }
}

/// HomeScreen - Welcome page + navigate to comics list
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comics Reader Home'),
        backgroundColor: scheme.primary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.menu_book_rounded,
                  size: 100, color: Colors.deepPurple),
              const SizedBox(height: 16),
              const Text(
                'Welcome to the Indian Comics Reader 🇮🇳',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Explore popular Indian comics and learn about their authors. '
                'Tap below to browse and view details of your favourite comics!',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                icon: const Icon(Icons.auto_stories),
                label: const Text('Explore Comics'),
                onPressed: () => Navigator.pushNamed(context, '/comics'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Model - Comic
class Comic {
  final String title;
  final String author;
  final String description;

  const Comic(
      {required this.title, required this.author, required this.description});
}

/// Comics List Screen - shows list of comics
class ComicsListScreen extends StatelessWidget {
  const ComicsListScreen({super.key});

  final List<Comic> comics = const [
    Comic(
      title: "Tinkle Digest",
      author: "Anant Pai",
      description:
          "A beloved Indian comic magazine filled with fun stories, puzzles, and classic characters like Suppandi and Shambu.",
    ),
    Comic(
      title: "Chacha Chaudhary",
      author: "Pran Kumar Sharma",
      description:
          "The adventures of Chacha Chaudhary, whose brain works faster than a computer, alongside his giant friend Sabu.",
    ),
    Comic(
      title: "Amar Chitra Katha",
      author: "Anant Pai",
      description:
          "A legendary series depicting Indian mythology, history, and folklore through beautifully illustrated comic stories.",
    ),
    Comic(
      title: "Bahadur",
      author: "Aabid Surti",
      description:
          "India’s first action hero comic, following Bahadur’s journey to fight crime and bandits in rural India.",
    ),
    Comic(
      title: "Nagraj",
      author: "Sanjay Gupta",
      description:
          "A superhero comic character who uses snakes and superpowers to protect the world from evil forces.",
    ),
    Comic(
      title: "Super Commando Dhruva",
      author: "Anupam Sinha",
      description:
          "A brave orphan turned superhero who fights crime using his intelligence and martial arts, not superpowers.",
    ),
    Comic(
      title: "Shikari Shambhu",
      author: "Vijay Samson",
      description:
          "A funny, cowardly hunter who always gets credit for catching animals — even when it’s pure luck!",
    ),
    Comic(
      title: "Tenali Raman",
      author: "Amar Chitra Katha Series",
      description:
          "A witty court poet from Vijayanagar known for his intelligence, humor, and quick thinking.",
    ),
    Comic(
      title: "Akbar-Birbal",
      author: "Various Indian Writers",
      description:
          "Stories of Emperor Akbar and his wise minister Birbal — showcasing humor, wisdom, and moral lessons.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Indian Comics List'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: comics.length,
        itemBuilder: (context, index) {
          final comic = comics[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.book, color: Colors.deepPurple),
              title: Text(comic.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Author: ${comic.author}"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.pushNamed(
                context,
                '/details',
                arguments: comic,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Comic Details Screen - shows description
class ComicDetailsScreen extends StatelessWidget {
  const ComicDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    final Comic comic = (args is Comic)
        ? args
        : const Comic(
            title: "Unknown",
            author: "Unknown",
            description: "No description available.");

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Comic Details'),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              comic.title,
              style: TextStyle(
                fontSize: 24,
                color: scheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text("Author: ${comic.author}",
                style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic)),
            const SizedBox(height: 16),
            Text(
              comic.description,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to List'),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
