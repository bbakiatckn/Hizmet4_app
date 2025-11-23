import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> services = [
    {"icon": Icons.electrical_services, "name": "Elektrikçi"},
    {"icon": Icons.local_pharmacy, "name": "Nöbetçi Eczane"},
    {"icon": Icons.restaurant, "name": "Yemek Siparişi"},
    {"icon": Icons.plumbing, "name": "Tesisatçı"},
    {"icon": Icons.build, "name": "Tamirci"},
    {"icon": Icons.local_shipping, "name": "Kurye"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hizmet Uygulaması'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: services.length,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.1),
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(services[index]["icon"], size: 50, color: Colors.blue),
                    SizedBox(height: 12),
                    Text(services[index]["name"], style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
