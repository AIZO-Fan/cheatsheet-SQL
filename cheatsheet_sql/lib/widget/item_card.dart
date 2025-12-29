import 'package:flutter/material.dart';
import 'package:wisata_candi/models/SqlCheat.dart';
import 'package:wisata_candi/screens/detaill_screen.dart';
class ItemCard extends StatelessWidget {
  final SqlCheat sqlCheat;

  const ItemCard({super.key, required this.sqlCheat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(sqlCheat: sqlCheat),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar SQL
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15),
                ),
                child: Image.asset(
                  sqlCheat.image,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // Judul
            Padding(
              padding: const EdgeInsets.only(left: 12, top: 8),
              child: Text(
                sqlCheat.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Subtitle
            Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 8),
              child: Text(
                sqlCheat.subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
