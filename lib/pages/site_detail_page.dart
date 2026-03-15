import 'package:flutter/material.dart';
import '../models/site_model.dart';

class DetailsPage extends StatelessWidget {
  final SiteTouristique site;

  const DetailsPage({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // --- HEADER PREMIUM : IMAGE ANIMÉE ---
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            stretch: true,
            backgroundColor: const Color(0xFF1B5E20),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(site.nom,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                ),
              ),
              background: Hero(
                tag: 'hero-${site.id}', // Animation fluide depuis l'accueil
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(site.image, fit: BoxFit.cover),
                    // Dégradé pour la lisibilité du titre
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black54],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // --- CONTENU PRINCIPAL ---
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("📖 À propos du site",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text(
                    site.description,
                    style: TextStyle(fontSize: 16, height: 1.6, color: Colors.grey[800]),
                  ),
                  const SizedBox(height: 30),

                  // BOUTONS DE NAVIGATION PREMIUM
                  _buildPremiumButton(context, "EXPLORER LE SITE", Icons.explore, Colors.orange, site.attractions),
                  _buildPremiumButton(context, "RESTAURANT ", Icons.restaurant, Colors.redAccent, site.restaurants),
                  _buildPremiumButton(context, " HEBERGEMENT", Icons.hotel, Colors.blueAccent, site.hebergements),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumButton(BuildContext context, String label, IconData icon, Color color, List<LieuDetail> items) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: ListTile(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => InfoListPage(title: label, items: items, themeColor: color)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.white)),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

// --- PAGE DE LISTE SECONDAIRE PREMIUM ---
class InfoListPage extends StatelessWidget {
  final String title;
  final List<LieuDetail> items;
  final Color themeColor;

  const InfoListPage({super.key, required this.title, required this.items, required this.themeColor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: themeColor, foregroundColor: Colors.white),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            clipBehavior: Clip.antiAlias,
            elevation: 5,
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(item.imagePath, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.nom, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      if (item.resume.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(item.resume, style: TextStyle(color: Colors.grey[700], height: 1.4)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}