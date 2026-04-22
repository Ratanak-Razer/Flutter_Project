import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:strike_badminton_shop/screens/product_detail_screen.dart';
import 'package:strike_badminton_shop/screens/victor_slider_screen.dart';
import 'package:strike_badminton_shop/screens/yonex_slider_screen.dart';
import 'package:strike_badminton_shop/data/sample_data.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Rackets',
    'Shuttlecocks',
    'Grips',
    'Shoes'
  ];

  late List<Map<String, dynamic>> sliders;

  // ================= INIT =================
  @override
  void initState() {
    super.initState();

    sliders = [
      {
        "img": "assets/banner1.png",
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const YonexSliderScreen()),
          );
        }
      },
      {
        "img": "assets/banner2.jpg",
        "onTap": () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VictorSliderScreen()),
          );
        }
      },
      {
        "img": "assets/banner3.jpg",
        "onTap": () {
          setState(() {
            selectedCategory = "Shuttlecocks";
            searchQuery = '';
            _searchController.clear();
          });
        }
      },
      {
        "img": "assets/img/banner4.jpg",
        "onTap": () {
          setState(() {
            selectedCategory = "Grips";
            searchQuery = '';
            _searchController.clear();
          });
        }
      },
    ];
  }

  // ================= FILTER LOGIC =================
  List<dynamic> get filteredProducts {
    return products.where((p) {
      final matchesCategory =
          selectedCategory == 'All' || p.category == selectedCategory;

      final matchesSearch = p.name
          .toLowerCase()
          .contains(searchQuery.toLowerCase()) ||
          p.category.toLowerCase().contains(searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        children: [

          const SizedBox(height: 10),

          // ================= SEARCH =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search rackets, shoes, grips...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      searchQuery = '';
                    });
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ================= CAROUSEL =================
          CarouselSlider(
            options: CarouselOptions(
              height: 180,
              autoPlay: true,
              enlargeCenterPage: true,
              autoPlayInterval: const Duration(seconds: 3),
            ),
            items: sliders.map((item) {
              return GestureDetector(
                onTap: item["onTap"],
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    image: DecorationImage(
                      image: AssetImage(item["img"]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          // ================= CATEGORY =================
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = selectedCategory == cat;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    showCheckmark: false, // This line removes the check mark
                    selectedColor: Colors.blueAccent,
                    backgroundColor: Colors.grey.shade200,
                    pressElevation: 2,
                    elevation: isSelected ? 4 : 0,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = cat;
                        searchQuery = '';
                        _searchController.clear();
                      });
                    },
                  )
                );
              },
            ),
          ),

          const SizedBox(height: 5),

          // ================= PRODUCT GRID =================
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
              child: Text(
                "No products found",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: filteredProducts.length, // ✅ FIXED
              itemBuilder: (context, index) {
                final product = filteredProducts[index]; // ✅ FIXED

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  child: ProductCard(product: product),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
