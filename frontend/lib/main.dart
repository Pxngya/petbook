
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/pet_service.dart';
import 'screens/pet_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      // PetService()..fetchPets() คือการเรียกใช้ฟังก์ชัน fetchPets ทันทีที่ Service ถูกสร้าง
      create: (context) => PetService()..fetchPets(), 
      child: const PetBookApp(),
    ),
  );
}

class PetBookApp extends StatelessWidget {
  const PetBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetBook',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const PetListScreen(),
    );
  }
}