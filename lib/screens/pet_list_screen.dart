import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/pet.dart';
import 'pet_form_screen.dart';

class PetListScreen extends StatefulWidget {
  const PetListScreen({super.key});

  @override
  State<PetListScreen> createState() => _PetListScreenState();
}

class _PetListScreenState extends State<PetListScreen> {
  List<Pet> pets = [];

  void loadPets() async {
    pets = await DBHelper.getPets();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Hewan')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PetFormScreen()),
          );
          loadPets();
        },
      ),
      body: pets.isEmpty
          ? const Center(child: Text('Belum ada data hewan'))
          : ListView.builder(
              itemCount: pets.length,
              itemBuilder: (context, index) {
                final pet = pets[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  elevation: 4,
                  child: ListTile(
                    leading: const Icon(Icons.pets, color: Colors.teal),
                    title: Text(pet.name),
                    subtitle: Text('Jenis: ${pet.type}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await DBHelper.deletePet(pet.id!);
                        loadPets();
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
