import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemPage extends StatelessWidget {
  // Tambahkan variabel item dan constructor untuk menerima data dari go_router
  final Item item;
  const ItemPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Hero(
                    tag: item.name,
                    child: Image.network(
                      item.imageUrl,
                      width: double.infinity, 
                      height: 300, 
                      fit: BoxFit.cover
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Text('Harga: Rp ${item.price}', style: const TextStyle(fontSize: 20, color: Colors.orange)),
                        const Divider(height: 30),
                        
                        // Pecah Widget (Jawab No 5)
                        _buildDetailRow(Icons.inventory, 'Stok: ${item.stock}'),
                        _buildDetailRow(Icons.star, 'Rating: ${item.rating} / 5.0'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Menambahkan Nama dan NIM di Footer (Jawab no 5)
          _buildFooter(), 
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  // Footer Nama & Nim
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: const Border(top: BorderSide(color: Colors.black12)),
      ),
      child: const Text(
        'Dela Ayu Regita - [2407027]',
        textAlign: TextAlign.center,
        style: TextStyle(fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
      ),
    );
  }
}