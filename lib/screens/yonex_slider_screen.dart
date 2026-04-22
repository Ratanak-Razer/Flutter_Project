import 'package:flutter/material.dart';
import 'package:strike_badminton_shop/screens/product_detail_screen.dart';
import '../data/sample_data.dart';
import '../widgets/product_card.dart';

class YonexSliderScreen extends StatefulWidget {
  const YonexSliderScreen({super.key});

  @override
  State<YonexSliderScreen> createState() => _YonexSliderScreenState();
}

class _YonexSliderScreenState extends State<YonexSliderScreen> {
  String selectedCategory = 'All';
  String searchQuery = ''; // Track search text
  final TextEditingController _searchController = TextEditingController();

  List<String> categories = ['All', 'Rackets', 'Shuttlecocks', 'Grips', 'Shoes', 'Uniforms'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Combine Category and Search filtering
    final filteredProducts = products.where((p) {
      // Logic: Must be Yonex AND (All categories OR specific category) AND match search
      bool isYonex = p.brand.toLowerCase() == 'yonex';
      bool matchesCategory = selectedCategory == 'All' || p.category == selectedCategory;
      bool matchesSearch = p.name.toLowerCase().contains(searchQuery.toLowerCase());

      return isYonex && matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Yonex Collection",
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1C1E)),
        ),
      ),
      body: Column(
        children: [
          // Search Box
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: "Search Yonex gear...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => searchQuery = '');
                    })
                    : null,
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Categories List
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: selectedCategory == cat,
                    selectedColor: Colors.blue[800],
                    backgroundColor: Colors.grey.shade200,
                    labelStyle: TextStyle(
                      color: selectedCategory == cat ? Colors.white : Colors.black,
                    ),
                    onSelected: (_) => setState(() => selectedCategory = cat),
                  ),
                );
              },
            ),
          ),

          // Products Grid
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(child: Text("No products found"))
                : GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index]; // Define first

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(product: product),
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