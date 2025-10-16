// frontend/lib/models/pet.dart

class Pet {
  final String id;
  String name;
  String species;

  // [3] Model Class: Field ที่ Mapping กับ PocketBase
  Pet({
    required this.id,
    required this.name,
    required this.species,
  });

  factory Pet.fromPocketBase(Map<String, dynamic> json) {
    // แปลง JSON จาก PocketBase เป็น Dart Object
    return Pet(
      id: json['id'] as String,
      name: json['name'] as String,
      species: json['species'] as String,
    );
  }

  Map<String, dynamic> toPocketBaseJson() {
    // แปลง Dart Object เป็น JSON เพื่อส่งกลับไปยัง PocketBase (สำหรับ Update)
    return {
      'name': name,
      'species': species,
    };
  }
}