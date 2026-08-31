import 'package:flutter/material.dart';

class Account extends StatelessWidget {
  const Account({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Account',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [


            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage(
                'assets/profile.jpg',
              ),
            ),
            const SizedBox(height: 15),

            const Text(
              'Abdelrahman',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'abdelrahman@gmail.com',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 30),


            accountItem(
              Icons.shopping_bag_outlined,
              'My Orders',
              'View your orders',
            ),


            accountItem(
              Icons.favorite_border,
              'Favorites',
              'Your favorite perfumes',
            ),


            accountItem(
              Icons.location_on_outlined,
              'My Address',
              'Manage your addresses',
            ),
           accountItem(Icons.notifications_none,
               'Notifications',
             'Manage your notifications',
               ),
            accountItem(Icons.info_outline,
                'About',
                'About AURAA',

            ),



            accountItem(
              Icons.settings_outlined,
              'Settings',
              'Account settings',
            ),


           /* accountItem(
              Icons.help_outline,
              'Help & Support',
              'Get help and support',
            ),*/

            const SizedBox(height: 15),


            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.red.shade200,
                ),
                borderRadius: BorderRadius.circular(12),
              ),

              child: ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: Colors.red,
                ),

                title: const Text(
                  'Logout',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                onTap: () {
                  // Logout later
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Account Item
  static Widget accountItem(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: const Color(0xffF8F8F8),
        borderRadius: BorderRadius.circular(12),
      ),

      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.black87,
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }
}