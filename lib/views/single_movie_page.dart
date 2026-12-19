import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../data/movies_data.dart';

class SingleMoviePage extends StatefulWidget {
  const SingleMoviePage({super.key});

  @override
  State<SingleMoviePage> createState() => _SingleMoviePageState();
}

class _SingleMoviePageState extends State<SingleMoviePage> {
  Movie selectedMovie = movies.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies App'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),

            child: Column(
              children: [

                DropdownButton<Movie>(
                  value: selectedMovie,
                  isExpanded: true,

                  items: movies.map((Movie movie) {
                    return DropdownMenuItem<Movie>(
                      value: movie,
                      child: Text(movie.title),
                    );
                  }).toList(),

                  onChanged: (Movie? newMovie) {
                    if (newMovie != null) {
                      setState(() {
                        selectedMovie = newMovie;
                      });
                    }
                  },
                ),

                const SizedBox(height: 20),

                Card(
                  elevation: 5,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      AspectRatio(
                        aspectRatio: 2 / 3,
                        child: Image.asset(
                          selectedMovie.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 80,
                              ),
                            );
                          },
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(15),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              selectedMovie.title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              selectedMovie.description,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}