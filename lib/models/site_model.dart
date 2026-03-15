class LieuDetail {
  final String nom;
  final String imagePath;
  final String resume;

  LieuDetail({
    required this.nom,
    required this.imagePath,
    this.resume = "",
  });
}

class SiteTouristique {
  final String id;
  final String nom;
  final String image;
  final String description;
  final List<LieuDetail> attractions;
  final List<LieuDetail> restaurants;
  final List<LieuDetail> hebergements;

  SiteTouristique({
    required this.id,
    required this.nom,
    required this.image,
    required this.description,
    required this.attractions,
    required this.restaurants,
    required this.hebergements,
  });
}