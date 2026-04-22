import '../models/product.dart';
import 'package:flutter/material.dart';

List<Product> products = [
  // Racket ////////////////////////////////////
  Product(
    name: 'Yonex Arcsaber 11 Pro',
    category: 'Rackets',
    image: 'assets/img/arcsaber11pro.png',
    brand: 'Yonex',
    price: 190,
    description:
    'Professional control racket for precision and accuracy.\n'
        'Weight: 3U (88g)\n'
        'Balance: Even Balance\n'
        'Flex: Stiff\n'
        'Max Tension: 28–30 lbs\n'
        'Frame: Control Support Cap Frame\n'
        'Shaft: High Modulus Graphite\n'
        'Play Style: Control / All-Round',
  ),

  Product(
    name: 'Yonex Astrox 100 ZZ',
    category: 'Rackets',
    image: 'assets/img/astrox100zz.png',
    brand: 'Yonex',
    price: 210,
    description:
    'Top-tier power racket for aggressive smash players.\n'
        'Weight: 4U (83g)\n'
        'Balance: Head Heavy\n'
        'Flex: Extra Stiff\n'
        'Max Tension: 29–31 lbs\n'
        'Frame: Rotational Generator System\n'
        'Shaft: Namd Graphite\n'
        'Play Style: Aggressive Attacking',
  ),

  Product(
    name: 'Yonex Astrox 99 Pro',
    category: 'Rackets',
    image: 'assets/img/astrox99pro.png',
    brand: 'Yonex',
    price: 205,
    description:
    'Heavy smash power with solid control.\n'
        'Weight: 3U (88g)\n'
        'Balance: Head Heavy\n'
        'Flex: Stiff\n'
        'Max Tension: 28–30 lbs\n'
        'Frame: Power Frame\n'
        'Shaft: Namd Graphite\n'
        'Play Style: Power Smash Attacker',
  ),

  Product(
    name: 'Yonex Astrox 88D Pro',
    category: 'Rackets',
    image: 'assets/img/astrox88dpro.png',
    brand: 'Yonex',
    price: 200,
    description:
    'Power racket for back-court attacking players.\n'
        'Weight: 3U (88g)\n'
        'Balance: Head Heavy\n'
        'Flex: Stiff\n'
        'Max Tension: 28–30 lbs\n'
        'Frame: Rotational Generator System\n'
        'Shaft: High Modulus Graphite\n'
        'Play Style: Back-court Attacker',
  ),

  Product(
    name: 'Yonex Astrox 88S Pro',
    category: 'Rackets',
    image: 'assets/img/astrox88spro.png',
    brand: 'Yonex',
    price: 200,
    description:
    'Speed and control racket for front-court players.\n'
        'Weight: 4U (83g)\n'
        'Balance: Head Heavy\n'
        'Flex: Stiff\n'
        'Max Tension: 28 lbs\n'
        'Frame: Compact Frame\n'
        'Shaft: High Modulus Graphite\n'
        'Play Style: Front-court Control',
  ),

  Product(
    name: 'Yonex Nanoflare 1000Z',
    category: 'Rackets',
    image: 'assets/img/nanoflare1000z.png',
    brand: 'Yonex',
    price: 215,
    description:
    'Ultra-fast racket for speed and defense.\n'
        'Weight: 4U (83g)\n'
        'Balance: Head Light\n'
        'Flex: Stiff\n'
        'Max Tension: 28 lbs\n'
        'Frame: Sonic Flare Frame\n'
        'Shaft: Ultra Slim Graphite\n'
        'Play Style: Speed / Defense / Counter Attack',
  ),

  Product(
    name: 'Victor Thruster Ryuga',
    category: 'Rackets',
    brand: 'Victor',
    image: 'assets/victor/thruster_ryuga.png',
    price: 190,
    description:
    'Power racket designed for aggressive attacking play.\n'
        'Weight: 3U (88g)\n'
        'Balance: Head Heavy\n'
        'Flex: Stiff\n'
        'Max Tension: 30 lbs\n'
        'Frame: Power Box Frame\n'
        'Shaft: Pyrofil Graphite\n'
        'Play Style: Smash Attacker',
  ),

  Product(
    name: 'Victor Brave Sword 12',
    category: 'Rackets',
    brand: 'Victor',
    image: 'assets/victor/bravesword_12.png',
    price: 160,
    description:
    'Fast aerodynamic racket for speed and control players.\n'
        'Weight: 4U (83g)\n'
        'Balance: Even Balance\n'
        'Flex: Medium\n'
        'Max Tension: 28 lbs\n'
        'Frame: Sword Frame Aerodynamics\n'
        'Shaft: High Resilience Graphite\n'
        'Play Style: Speed / Control',
  ),


  // Shuttlecock /////////////////////////////////////////////
  Product(
      name: 'Yonex Aerosensa 40',
      category: 'Shuttlecocks',
      image: 'assets/shuttle1.jpg',
      brand: 'Yonex',
      price: 45,
      description: 'Tournament shuttlecock'
  ),
  Product(
    name: 'Yonex Mavis 200 (Pack)',
    category: 'Shuttlecocks',
    image: 'assets/yonex/mavis200.png',
    brand: 'Yonex',
    price: 15,
    description: 'Durable nylon shuttlecock for training and daily practice',
  ),

  Product(
    name: 'Yonex Mavis 350 (Green Cap)',
    category: 'Shuttlecocks',
    image: 'assets/yonex/mavis350_green.png',
    brand: 'Yonex',
    price: 18,
    description: 'Nylon shuttlecock with stable flight and consistent speed',
  ),

  Product(
    name: 'Yonex Aerosensa AS30 (12 Pack)',
    category: 'Shuttlecocks',
    image: 'assets/yonex/as30.png',
    brand: 'Yonex',
    price: 38,
    description: 'Mid-level feather shuttlecock for club and competitive play',
  ),

  Product(
    name: 'Yonex Aerosensa AS50 (12 Pack)',
    category: 'Shuttlecocks',
    image: 'assets/yonex/as50.png',
    brand: 'Yonex',
    price: 52,
    description: 'Tournament-grade feather shuttlecock for professional matches',
  ),


  Product(
    name: 'Victor Champion No.1 (Feather)',
    category: 'Shuttlecocks',
    brand: 'Victor',
    image: 'assets/victor/champion1.png',
    price: 35,
    description: 'High-quality feather shuttlecock for competitive matches',
  ),

  Product(
    name: 'Victor Gold Champion',
    category: 'Shuttlecocks',
    brand: 'Victor',
    image: 'assets/victor/gold_champion.png',
    price: 32,
    description: 'Durable feather shuttlecock with stable flight performance',
  ),

  Product(
    name: 'Victor Master Ace',
    category: 'Shuttlecocks',
    brand: 'Victor',
    image: 'assets/victor/master_ace.png',
    price: 28,
    description: 'Training feather shuttlecock with good durability',
  ),


  // Grips ///////////////////////////////////////////////////////////////////
  Product(
    name: 'Yonex E-Tec 901 Badminton Racquet Grip',
    category: 'Grips',
    image: 'assets/img/etec901_grip.png',
    brand: 'Yonex',
    price: 65 , // USD approx
    description: 'High-quality Yonex E-Tec 901 grip with anti-slip, sweat-absorbent surface for strong control and comfort',
  ),

  Product(
    name: 'Yonex Super Grap Overgrip (Pack of 3)',
    category: 'Grips',
    image: 'assets/yonex/super_grap.png',
    brand: 'Yonex',
    price: 8,
    description: 'Classic Yonex overgrip with tacky feel and excellent sweat absorption',
  ),

  Product(
    name: 'Yonex AC102EX Absorbent Grip (Pack of 3)',
    category: 'Grips',
    image: 'assets/yonex/ac102ex_grip.png',
    brand: 'Yonex',
    price: 9,
    description: 'Absorbent grip with soft feel and great moisture control',
  ),

  Product(
    name: 'Victor Overgrip GR262',
    category: 'Grips',
    brand: 'Victor',
    image: 'assets/victor/gr262.png',
    price: 5,
    description: 'Tacky overgrip with strong anti-slip performance',
  ),

  Product(
    name: 'Victor Cushion Grip GR233',
    category: 'Grips',
    brand: 'Victor',
    image: 'assets/victor/gr233.png',
    price: 6,
    description: 'Soft cushion grip for comfort and vibration reduction',
  ),

  //Shoes /////////////////////////////////////////////////////////////////////////////////
  Product(
      name: 'Yonex Power Cushion',
      category: 'Shoes',
      image: 'assets/img/shoes1.png',
      brand: 'Yonex',
      price: 120,
      description: 'Professional badminton shoes'
  ),

  Product(
    name: 'Yonex Power Cushion 88 Dial (3rd Gen)',
    category: 'Shoes',
    image: 'assets/yonex/pc88_dial.png',
    brand: 'Yonex',
    price: 180,
    description: 'High-performance badminton shoes with advanced cushioning and stability',
  ),

  Product(
    name: 'Yonex Power Cushion Aerus Z (2nd Gen)',
    category: 'Shoes',
    image: 'assets/yonex/aerus_z2.png',
    brand: 'Yonex',
    price: 165,
    description: 'Ultra-lightweight shoes for speed, agility, and fast footwork',
  ),


  Product(
    name: 'Yonex Power Cushion Cascade Accel',
    category: 'Shoes',
    image: 'assets/yonex/cascade_accel.png',
    brand: 'Yonex',
    price: 105,
    description: 'Reliable court grip and cushioning for intermediate players',
  ),


  Product(
    name: 'Victor A970 NitroLite',
    category: 'Shoes',
    brand: 'Victor',
    image: 'assets/victor/a970.png',
    price: 155,
    description: 'High-performance shoes with excellent cushioning and stability',
  ),

  Product(
    name: 'Victor A922',
    category: 'Shoes',
    brand: 'Victor',
    image: 'assets/victor/a922.png',
    price: 135,
    description: 'Comfortable badminton shoes with strong court grip',
  ),

  Product(
    name: 'Victor P9200III',
    category: 'Shoes',
    brand: 'Victor',
    image: 'assets/victor/p9200iii.png',
    price: 165,
    description: 'Professional tournament shoes with superior support',
  ),


];

class ProductScreen extends StatefulWidget {
  const ProductScreen({Key? key}) : super(key: key);

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> filteredProducts = [];

  // ✅ MUST be inside State class
  @override
  void initState() {
    super.initState();
    filteredProducts = products;   // initial load
  }

  // ✅ MUST be inside State class
  void _runFilter(String enteredKeyword) {
    List<Product> results = [];

    if (enteredKeyword.isEmpty) {
      results = products;
    } else {
      results = products.where((product) =>
      product.name.toLowerCase().contains(enteredKeyword.toLowerCase()) ||
          product.category.toLowerCase().contains(enteredKeyword.toLowerCase())
      ).toList();
    }

    setState(() {
      filteredProducts = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: Column(
        children: [

          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: _runFilter,
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // 📦 Product list
          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return ListTile(
                  leading: Image.asset(product.image, width: 50),
                  title: Text(product.name),
                  subtitle: Text(product.category),
                  trailing: Text("\$${product.price}"),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}



