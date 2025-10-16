
import 'package:flutter/foundation.dart';
import 'package:pocketbase/pocketbase.dart';
import '../models/pet.dart';
import 'package:faker/faker.dart'; // สำหรับ Faker

class PetService with ChangeNotifier {
  // ตั้งค่า PocketBase client
  final pb = PocketBase('http://127.0.0.1:8090'); // ***ตรวจสอบ URL ให้ถูกต้อง***
  List<Pet> _pets = [];
  List<Pet> get pets => _pets;

  Future<void> fetchPets() async {
    try {
      final records = await pb.collection('pets').getList(sort: '-created');
      _pets = records.items.map((record) => Pet.fromPocketBase(record.data..['id'] = record.id)).toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching pets: $e');
    }
  }

  // CREATE: เพิ่มข้อมูล
  Future<void> addPet(String name, String species) async {
  // *** ตรวจสอบว่าโค้ด body อยู่ในรูปแบบนี้เท่านั้น ***
    final body = {
      'name': name,
      'species': species,
  };
    try {
      final record = await pb.collection('pets').create(body: body);
      _pets.insert(0, Pet.fromPocketBase(record.data..['id'] = record.id)); // <-- อย่าลืมเพิ่มโค้ดนี้กลับเข้ามา
      notifyListeners();
  }   catch (e) {
      print('Error adding pet: $e');
  }
}
  // UPDATE: แก้ไขข้อมูล
  Future<void> updatePet(Pet pet) async {
    try {
      // อธิบายคำสั่งนี้: ใช้ ID เพื่ออัปเดตข้อมูลด้วย JSON
      await pb.collection('pets').update(pet.id, body: pet.toPocketBaseJson());
      final index = _pets.indexWhere((p) => p.id == pet.id);
      if (index != -1) {
        _pets[index] = pet;
        notifyListeners();
      }
    } catch (e) {
      print('Error updating pet: $e');
    }
  }

  // DELETE: ลบข้อมูล
  Future<void> deletePet(String id) async {
    try {
      await pb.collection('pets').delete(id);
      _pets.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      print('Error deleting pet: $e');
    }
  }

  // [4] อธิบายคำสั่งใน script สำหรับสร้างข้อมูลจำลองด้วย faker
  Future<void> seedData() async {
    final faker = Faker();
    const int count = 10;
    for (int i = 0; i < count; i++) {
      final name = faker.person.firstName();
      final species = faker.lorem.word();
      final body = {
        'name': name,
        'species': species
      // ลบ บรรทัด 'is_adopted': false ออกไป
    };
      await pb.collection('pets').create(body: body);
  }
  await fetchPets();
}
}