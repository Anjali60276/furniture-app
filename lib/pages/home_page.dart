import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:furniture_app/pages/primary_scaffold.dart';
import '../data/dummy_data.dart';
import '../widgets/product_cards.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String selectedCategory = "All Product";

  List filteredProducts = products;
  

  
  
  final TextEditingController searchController = TextEditingController();

  final List<String> categories = [
    "All Product",
    "Living Room",
    "Office",
    "Table",
  ];

  void filterCategory(String category) {
    setState(() {
      selectedCategory = category;

      if (category == "All Product") {
        filteredProducts = products;
      } else if (category == "Living Room") {
        filteredProducts = products
            .where(
              (product) => product.title.contains("Sofa"),
            )
            .toList();
      } else if (category == "Office") {
        filteredProducts = products
            .where(
              (product) => product.title.contains("Office"),
            )
            .toList();
      } else if (category == "Table") {
        filteredProducts = products
            .where(
              (product) => product.title.contains("Table"),
            )
            .toList();
      }
    });
  }
  
  void searchProducts(String query) {
  setState(() {
    filteredProducts = products.where((product) {
      return product.title
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();
  });
}

  @override
  Widget build(BuildContext context) {
    return PrimaryScaffold(
      title: 'Furniture Store',

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// BANNER
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 320,
              child: Stack(
                children: [
                  Container(
                    height: 320,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          'assets/images/furniture_banner.png',
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),

                  const Positioned(
                    left: 60,
                    bottom: 250,
                    child: SizedBox(
                      width: 250,
                      child: Text(
                        "Find Furniture You'll Love !! – Delivered to Your Door.",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: TextField(
                      controller: searchController,
                      onChanged: (value) {
                      searchProducts(value);
         },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: 'Search furniture',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// FILTER CHIPS
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return Padding(
                    padding: const EdgeInsets.only(
                      right: 12,
                    ),
                    child: FilterChip(
                      label: Text(category),

                      selected:
                          selectedCategory == category,

                      selectedColor:
                          Colors.brown.shade200,

                      checkmarkColor: Colors.black,

                      onSelected: (value) {
                        filterCategory(category);
                      },
                    ),
                  );
                },
              ),
            ),

            /// PRODUCTS GRID
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.50,
                ),
                itemBuilder: (context, index) {
                return ProductCard(
  product: filteredProducts[index],
  onAddToCart: () {},
);
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            label: 'Favorite',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Person',
          ),
        ],
      ),
    );
  }
  
 
}