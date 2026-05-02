import 'package:flutter/material.dart';
import '../../widgets/perfume_card.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final perfumes = [
      {
        "name": "Dior Sauvage",
        "brand": "Dior",
        "price": 89990.0,
        "image":
            "https://images-static.nykaa.com/media/catalog/product/d/b/db992ab3348901250146_1.jpg?tr=w-500",
        "description": "Fresco y amaderado",
        "stock": 5,
      },
      {
        "name": "Bleu de Chanel",
        "brand": "Chanel",
        "price": 119990.0,
        "image":
            "https://www.chanel.com/images/t_one/w_0.51,h_0.51,c_crop/q_auto:good,f_autoplus,fl_lossy,dpr_1.1/w_1020/bleu-de-chanel-eau-de-parfum-spray-3-4fl-oz--packshot-default-107360-9564894232606.jpg",
        "description": "Elegante y sofisticado",
        "stock": 3,
      },
      {
        "name": "Versace Eros",
        "brand": "Versace",
        "price": 79990.0,
        "image":
            "https://http2.mlstatic.com/D_NQ_NP_2X_722159-MLA46088855555_052021-F.webp",
        "description": "Intenso y seductor",
        "stock": 4,
      },
      {
        "name": "Armani Code",
        "brand": "Armani",
        "price": 99990.0,
        "image":
            "https://cl-dam-resizer.ecomm.cencosud.com/unsafe/adaptive-fit-in/3840x0/filters:quality(75)/paris/749883999/variant/images/7d5787d5-4d59-4260-b56a-a398a559bd17/749883999-0000-002.jpg",
        "description": "Clásico masculino",
        "stock": 7,
      },
      {
        "name": "One Million",
        "brand": "Paco Rabanne",
        "price": 84990.0,
        "image":
            "https://silkperfumes.cl/cdn/shop/files/paco-rabanne-one-million-parfum-100-ml-Silk-Perfumes.png?v=1750261960",
        "description": "Dulce y potente",
        "stock": 6,
      },
      {
        "name": "Invictus",
        "brand": "Paco Rabanne",
        "price": 87990.0,
        "image":
            "https://http2.mlstatic.com/D_NQ_NP_2X_950004-MLA90969259330_082025-F.webp",
        "description": "Fresco y deportivo",
        "stock": 5,
      },
      {
        "name": "Y Eau de Parfum",
        "brand": "YSL",
        "price": 109990.0,
        "image":
            "https://multimarcasperfumes.cl/cdn/shop/files/yedpintenseyvessanilauren100ml_1200x.png?v=1720209579",
        "description": "Moderno y elegante",
        "stock": 2,
      },
      {
        "name": "Le Male",
        "brand": "Jean Paul Gaultier",
        "price": 89990.0,
        "image":
            "https://cdnx.jumpseller.com/sairam/image/9032766/thumb/1500/1500?1590694269",
        "description": "Clásico intenso",
        "stock": 8,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfumes"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Buscador
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Buscar perfumes",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 🔐 Botón login
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/');
                },
                child: const Text("Iniciar sesión"),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 🛍️ Catálogo
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.78,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: perfumes.length,
              itemBuilder: (context, index) {
                final p = perfumes[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          name: p["name"] as String,
                          brand: p["brand"] as String,
                          price: p["price"] as double,
                          imageUrl: p["image"] as String,
                          description: p["description"] as String,
                          stock: p["stock"] as int,
                        ),
                      ),
                    );
                  },
                  child: PerfumeCard(
                    name: p["name"] as String,
                    brand: p["brand"] as String,
                    price: p["price"] as double,
                    imageUrl: p["image"] as String,
                    onAdd: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${p["name"]} agregado al carrito"),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
