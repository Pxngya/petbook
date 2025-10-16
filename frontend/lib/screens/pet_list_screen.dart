
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pet.dart';
import '../services/pet_service.dart';

class PetListScreen extends StatelessWidget {
  const PetListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final petService = Provider.of<PetService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PetBook'),
        actions: [
          // ปุ่มสำหรับรัน Seeding Script (Faker)
          IconButton(
            icon: const Icon(Icons.psychology),
            onPressed: () async {
              await petService.seedData();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('10 Records Seeded!')),
              );
              // [1] แสดงผลลัพธ์ข้อมูลที่เพิ่มขึ้นมาใน PocketBase
            },
            tooltip: 'Seed Data (Faker)',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: petService.fetchPets,
            tooltip: 'Refresh',
          ),
        ],
      ),
      // [3] อธิบายคำสั่งในการแสดงหน้ารายการของข้อมูลจากตารางใน pocketbase ด้วย ListView
      body: Consumer<PetService>(
        builder: (context, service, child) {
          if (service.pets.isEmpty) {
            return const Center(child: Text('No pets found. Try seeding data!'));
          }
          return ListView.builder(
            itemCount: service.pets.length,
            itemBuilder: (context, index) {
              final pet = service.pets[index];
              return PetListItem(pet: pet, petService: service);
            },
          );
        },
      ),
      // ปุ่มเพิ่มข้อมูล (CREATE)
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddPetDialog(context, petService),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddPetDialog(BuildContext context, PetService service) {
    final nameController = TextEditingController();
    final speciesController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Pet'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: speciesController, decoration: const InputDecoration(labelText: 'Species')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              service.addPet(nameController.text, speciesController.text);
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

// Widget สำหรับแสดงรายการแต่ละรายการ และจัดการแก้ไข/ลบ
class PetListItem extends StatelessWidget {
  final Pet pet;
  final PetService petService;

  const PetListItem({required this.pet, required this.petService, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        title: Text(pet.name),
        subtitle: Text(pet.species),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // [4] อธิบายคำสั่งในการแสดงหน้าแก้ไขข้อมูลของรายการที่เลือก UpdateView
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () => _showEditPetDialog(context, pet, petService),
              tooltip: 'Edit',
            ),
            // ปุ่มลบ (DELETE)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => petService.deletePet(pet.id),
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  // Dialog สำหรับแก้ไขข้อมูล (ทำหน้าที่เป็น UpdateView)
  void _showEditPetDialog(BuildContext context, Pet pet, PetService service) {
    final nameController = TextEditingController(text: pet.name);
    final speciesController = TextEditingController(text: pet.species);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Pet Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: speciesController, decoration: const InputDecoration(labelText: 'Species')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              // สร้าง Pet Object ใหม่ พร้อมข้อมูลที่แก้ไข
              final updatedPet = Pet(
                id: pet.id,
                name: nameController.text,
                species: speciesController.text,
                
              );
              service.updatePet(updatedPet); // ส่งไปอัปเดต และแสดงผลการแก้ไข
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}