import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wisata_candi/models/SqlCheat.dart';

class DetailScreen extends StatelessWidget {
  final SqlCheat sqlCheat;

  const DetailScreen({super.key, required this.sqlCheat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(sqlCheat.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar SQL
            Center(
              child: Image.asset(
                sqlCheat.image,
                height: 180,
              ),
            ),

            const SizedBox(height: 16),

            // Subtitle
            Text(
              sqlCheat.subtitle,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            // Deskripsi
            Text(
              sqlCheat.description,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
              ),
              textAlign: TextAlign.justify,
            ),

            const SizedBox(height: 24),

            // Judul contoh
            const Text(
              "Contoh Query SQL",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Code block
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SelectableText(
                sqlCheat.example,
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontFamily: 'monospace',
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Copy button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  Clipboard.setData(
                    ClipboardData(text: sqlCheat.example),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Query berhasil disalin"),
                    ),
                  );
                },
                icon: const Icon(Icons.copy),
                label: const Text("Copy Query"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
