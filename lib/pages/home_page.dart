import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/widgets.dart';
import 'package:navigasi/models/item.dart';

class HomePage extends StatelessWidget {
  final List<Item> items = [
    Item(
      name: 'Sugar', 
      price: 5000,
      imageUrl: 'https://tse4.mm.bing.net/th/id/OIP.xE5K0GD583o7fSfEsodjlAHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', 
      stock: 10, 
      rating: 4.5
    ),
    Item(
      name: 'Salt', 
      price: 2000, 
      imageUrl: 'https://th.bing.com/th/id/OIP.BoVAkoUoaXTRCARKXTaYYAHaJ7?w=115&h=180&c=7&r=0&o=7&dpr=1.5&pid=1.7&rm=3', 
      stock: 20, 
      rating: 4.0
    ),
  ];

 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 0.72, 
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return InkWell(
            onTap: () => context.push('/item', extra: item),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar 1:1 agar rata
                  AspectRatio(
                    aspectRatio: 1, 
                    child: Hero(
                      tag: item.name,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          item.imageUrl, 
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => 
                            const Center(child: Icon(Icons.broken_image)),
                        ),
                      ),
                    ),
                  ),
                  
                  // Detail teks yang lebih rapat
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name, 
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2), // Jarak kecil antara nama dan harga
                        Text(
                          'Rp ${item.price}', 
                          style: const TextStyle(
                            color: Colors.deepOrange, 
                            fontWeight: FontWeight.bold,
                            fontSize: 14
                          ),
                        ),
                        const SizedBox(height: 10), // Jarak sebelum baris stok
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Stok: ${item.stock}', 
                              style: const TextStyle(fontSize: 10, color: Colors.grey)
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 10),
                                const SizedBox(width: 2),
                                Text(
                                  '${item.rating}', 
                                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}