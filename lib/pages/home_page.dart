import 'package:flutter/material.dart';
import 'package:tourismee_bf/data/mock_data.dart';
import '../models/site_model.dart';
import '../pages/site_detail_page.dart'; // Import nécessaire pour la navigation

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<SiteTouristique> sitesAffiches = [];
  String query = "";

  @override
  void initState() {
    super.initState();
    sitesAffiches = tousLesSites;
  }

  void _filtrerSites(String valeur) {
    setState(() {
      query = valeur;
      sitesAffiches = tousLesSites
          .where((site) =>
      site.nom.toLowerCase().contains(valeur.toLowerCase()) ||
          site.description.toLowerCase().contains(valeur.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          "Burkina Tourisme",
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: TextField(
                onChanged: _filtrerSites,
                decoration: InputDecoration(
                  hintText: "Rechercher un site",
                  prefixIcon: const Icon(Icons.search, color: Colors.green),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
          Expanded(
            child: sitesAffiches.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              itemCount: sitesAffiches.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(25, 15, 20, 10),
                    child: Text(
                      query.isEmpty
                          ? "Destinations Incontournables"
                          : "Résultats de recherche",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2D3436),
                      ),
                    ),
                  );
                }
                final site = sitesAffiches[index - 1];
                // L'appel fonctionne maintenant car la classe est définie plus bas
                return SiteCardPremium(site: site);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.map_outlined, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 10),
          Text(
            "Aucun site trouvé pour '$query'",
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// --- LE WIDGET AVEC LE CADRAGE PARFAIT (Zéro surlignage rouge) ---
class SiteCardPremium extends StatelessWidget {
  final SiteTouristique site;

  const SiteCardPremium({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsPage(site: site)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // CADRAGE CARRÉ PRO
            Hero(
              tag: 'hero-${site.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  width: 90,
                  height: 90,
                  child: Image.asset(
                    site.image,
                    fit: BoxFit.cover, // Remplit sans déformer
                    alignment: const Alignment(0, -0.2), // Cadre légèrement vers le haut
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    site.nom,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Découvrir ce trésor",
                    style: TextStyle(
                      color: Colors.green[700],
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.black12),
          ],
        ),
      ),
    );
  }
}