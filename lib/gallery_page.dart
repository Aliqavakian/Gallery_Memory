import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'add_memory_page.dart';
import 'models/memory.dart';
import 'add_memory_page.dart'; // We'll create this next

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Memory Gallery'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Memory>('memoriesBox').listenable(),
        builder: (context, Box<Memory> box, _) {
          if (box.values.isEmpty) {
            return const Center(
              child: Text('No memories yet. Add some!'),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: box.values.length,
            itemBuilder: (context, index) {
              final memory = box.getAt(index);
              return GestureDetector(
                onTap: () {
                  // Optionally show memory details
                },
                child: Card(
                  child: Column(
                    children: [
                      Expanded(
                        child: memory!.imagePath != null
                            ? Image.file(
                          File(memory.imagePath!),
                          fit: BoxFit.cover,
                          width: double.infinity,
                        )
                            : const Icon(Icons.photo, size: 50),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Text(
                          memory.title ?? 'No Title',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddMemoryPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
