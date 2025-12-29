import 'package:flutter/material.dart';
import 'package:wisata_candi/data/sql_cheat_data.dart';
import 'package:wisata_candi/models/SqlCheat.dart';
import 'package:wisata_candi/widget/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cheatsheet SQL"),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
        ),
        itemCount: sqlCheatList.length,
        itemBuilder: (context, index) {
          SqlCheat sqlCheat = sqlCheatList[index];
          return ItemCard(sqlCheat: sqlCheat);
        },
      ),
    );
  }
}
