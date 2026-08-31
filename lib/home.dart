import 'package:flutter/material.dart';
import 'search.dart';
import ' bottom_nav.dart';
import 'product_card.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            // Logo and Account Button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'Auraa',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Account Button
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/account');
                    },
                    icon: const Icon(
                      Icons.person_outline,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            // Search
            const Search(),

            const SizedBox(height: 15),

            // Banner
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 120,
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Center(
                child: Text(
                  'Fresh Perfumes\nGet Up To 40% OFF',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Exclusive Offer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    'Exclusive Offer',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: Text(
                    'See all',
                    style: TextStyle(
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Products
            SizedBox(
              height: 230,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),

                children: const [

                  ProductCard(
                    image: 'assets/perfume1.jpeg',
                    name: 'Perfume One',
                    price: '\$20',
                  ),

                  ProductCard(
                    image: 'assets/perfume2.jpeg',
                    name: 'Perfume Two',
                    price: '\$25',
                  ),

                  ProductCard(
                    image: 'assets/perfume3.jpeg',
                    name: 'Perfume Three',
                    price: '\$30',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Best Selling
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    'Best Selling',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: Text(
                    'See all',
                    style: TextStyle(
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 230,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),

                children: const [

                  ProductCard(
                    image: 'assets/perfume4.jpeg',
                    name: 'Perfume Four',
                    price: '\$35',
                  ),

                  ProductCard(
                    image: 'assets/perfume1.jpeg',
                    name: 'Perfume One',
                    price: '\$20',
                  ),

                  ProductCard(
                    image: 'assets/perfume2.jpeg',
                    name: 'Perfume Two',
                    price: '\$25',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),

      bottomNavigationBar: const BottomNav(),
    );
  }
}