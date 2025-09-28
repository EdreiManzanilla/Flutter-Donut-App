// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/donuts.dart';
import '../models/donut.dart';
import '../widgets/donut_card.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import '../widgets/app_drawer.dart'; // Importa el nuevo drawer

class HomeScreen extends StatefulWidget {
  static const routeName = '/home'; // Ruta estática para consistencia
  
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = ['All', 'Classic', 'Filled', 'Special'];
  String selectedCategory = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Donut> get filteredDonuts {
    List<Donut> categoryFiltered;
    if (selectedCategory == 'All') {
      categoryFiltered = donuts;
    } else {
      categoryFiltered =
          donuts.where((d) => d.category == selectedCategory).toList();
    }

    if (_searchQuery.isEmpty) {
      return categoryFiltered;
    } else {
      return categoryFiltered
          .where((d) => d.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Donut Shop'),
        actions: [
          IconButton(
            icon: Badge(
              label: Text('${cart.totalItems}'),
              isLabelVisible: cart.totalItems > 0,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            onPressed: () {
              Navigator.pushNamed(context, CartScreen.routeName);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: const AppDrawer(), // <-- AÑADIDO: El menú lateral
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Barra de Búsqueda ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for donuts...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.zero
              ),
            ),
          ),

          // --- Selector de Categorías ---
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (ctx, i) {
                final category = categories[i];
                final isSelected = selectedCategory == category;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isSelected ? Theme.of(context).primaryColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        category,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // --- Grid de Donas ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.70, 
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: filteredDonuts.length,
                itemBuilder: (ctx, idx) {
                  return DonutCard(donut: filteredDonuts[idx]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}