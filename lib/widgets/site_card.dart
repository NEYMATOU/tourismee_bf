import 'package:flutter/material.dart';
import '../models/site_model.dart';

class InfoListPage extends StatelessWidget {
  final String title;
  final List<LieuDetail> items;
  final Color themeColor;

  const InfoListPage({
    super.key,
    required this.title,
    required this.items,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB), // Fond très clair pour le contraste
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return _buildPerfectRow(item);
        },
      ),
    );
  }

  Widget _buildPerfectRow(LieuDetail item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // --- 1. LE CADRAGE IMAGE IDENTIQUE À L'ACCUEIL ---
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: SizedBox(
              width: 95, // Taille légèrement augmentée pour le détail
              height: 95,
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover, // Remplit parfaitement le carré

                // On remonte légèrement le cadrage (-0.2) car les points
                // d'intérêts (plats, façades) sont souvent au-dessus du centre.
                alignment: const Alignment(0, -0.2),

                filterQuality: FilterQuality.high,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.image_not_supported, color: Colors.grey),
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // --- 2. CONTENU TEXTE ---
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.nom,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3436),
                  ),
                ),
                const SizedBox(height: 6),
                if (item.resume.isNotEmpty)
                  Text(
                    item.resume,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4, // Meilleure lisibilité
                    ),
                  ),
              ],
            ),
          ),

          // Petite flèche de rappel de la couleur du thème
          Icon(Icons.arrow_forward_ios_rounded,
              size: 14,
              color: themeColor.withOpacity(0.3)),
        ],
      ),
    );
  }
}