import '../models/site_model.dart';
List<SiteTouristique> tousLesSites = [
  // --- RÉGION DES CASCADES & OUEST ---
  SiteTouristique(
    id: "1",
    nom: "Pics de Sindou",
    image: "assets/images/sindou1.jpg",
    description: "Formations rocheuses sculptées par l'érosion, sacrées pour les Senoufo.",
    attractions: [
      LieuDetail(nom: "Randonnée guidée", imagePath: "assets/images/sindou4.jpg"),
      LieuDetail(nom: "Coucher de soleil", imagePath: "assets/images/sindou1.jpg"),
      LieuDetail(nom: "Village de Sindou", imagePath: "assets/images/soleil1.jpg"),
    ],
    restaurants: [
      LieuDetail(nom: "Relais des Pics", imagePath: "assets/images/vert1.jpg"),
      LieuDetail(nom: "Maquis Léraba", imagePath: "assets/images/maquis_leraba.jpg"),
    ],
    hebergements: [
      LieuDetail(nom: "Campement de Sindou", imagePath: "assets/images/hotol.jpg"),
      LieuDetail(nom: "Hôtel de la Cascade", imagePath: "assets/images/unnamed (2).jpg"),
    ],
  ),
  SiteTouristique(
    id: "2",
    nom: "Cascades de Karfiguéla",
    image: "assets/images/cascade2.jpg",
    description: "Chutes d'eau magnifiques entourées de falaises calcaires.",
    attractions: [
      LieuDetail(nom: "Baignade", imagePath: "assets/images/cascade7.jpg"),
      LieuDetail(nom: "Escalade", imagePath: "assets/images/banfora1.jpg"),
      LieuDetail(nom: "", imagePath: "assets/images/cascade2.jpg"),
    ],
    restaurants: [
      LieuDetail(nom: "Le Buffet des Cascades", imagePath: "assets/images/restau1.jpg"),
      LieuDetail(nom: "Paillote Banfora", imagePath: "assets/images/restau2.jpg")
      ,
    ],
    hebergements: [
      LieuDetail(nom: "Hôtel Canne à Sucre", imagePath: "assets/images/hotel1.jpg"),
      LieuDetail(nom: "Campement sous manguiers", imagePath: "assets/images/hebergement1.jpg"),
    ],
  ),
  SiteTouristique(
    id: "3",
    nom: "Dômes de Fabedougou",
    image: "assets/images/domes1.jpg",
    description: "Roches calcaires en forme de dômes rappelant des cathédrales.",
    attractions: [
      LieuDetail(nom: "Photographie", imagePath: "assets/images/domes1.jpg"),
      LieuDetail(nom: "Vue panoramique", imagePath: "assets/images/domes.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Relais de Banfora", imagePath: "assets/images/restau3.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel Calypso", imagePath: "assets/images/hebergement.jpg")],
  ),
  SiteTouristique(
    id: "4",
    nom: "Lac aux Hippopotames",
    image: "assets/images/hyppo1.jpg",
    description: "Réserve de biosphère à Bala où l'on observe les hippopotames.",
    attractions: [
      LieuDetail(nom: "", imagePath: "assets/images/hyppo1.jpg"),
      LieuDetail(nom: "", imagePath: "assets/images/hyppo2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis du lac", imagePath: "assets/images/restau4.jpg")],
    hebergements: [LieuDetail(nom: "Auberge de Bala", imagePath: "assets/images/hotel3.jpg")],
  ),
  SiteTouristique(
    id: "5" ,
    nom: "Grande Mosquée de Bobo",
    image: "assets/images/mosque3.jpg",
    description: "Chef-d'œuvre de l'architecture soudano-sahélienne en terre crue.",
    attractions: [
      LieuDetail(nom: "Visite guidée", imagePath: "assets/images/mosque2.jpg"),
      LieuDetail(nom: "Vieux quartier Dioulassoba", imagePath: "assets/images/mosque1.jpg"),
    ],
    restaurants: [
      LieuDetail(nom: "Le Grand Sud", imagePath: "assets/images/sud.jpg"),
      LieuDetail(nom: "Bistro Bobo", imagePath: "assets/images/boboo.jpg"),
    ],
    hebergements: [
      LieuDetail(nom: "Hôtel Sissiman", imagePath: "assets/images/sissi.jpg"),
      LieuDetail(nom: "Villa Bobo", imagePath: "assets/images/vilabo.jpg"),
    ],
  ),
  SiteTouristique(
    id: "6",
    nom: "Guinguette de Bobo",
    image: "assets/images/gingette1.png",
    description: "Source d'eau naturelle et lieu de détente prisé des Bobolais.",
    attractions: [
      LieuDetail(nom: "Détente au bord de l'eau", imagePath: "assets/images/gingii1.jpg"),
      LieuDetail(nom: "", imagePath: "assets/images/gingii2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis de la Guinguette", imagePath: "assets/images/gingi.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel l'Auberge", imagePath: "assets/images/hoto.jpg")],
  ),

  // --- RÉGION DU SUD-OUEST ---
  SiteTouristique(
    id: "7",
    nom: "Ruines de Loropéni",
    image: "assets/images/loropeni1.jpg",
    description: "Forteresse de pierre millénaire classée à l'UNESCO.",
    attractions: [
      LieuDetail(nom: "Histoire médiévale", imagePath: "assets/images/loropeni2.jpg"),
      LieuDetail(nom: "Remparts en pierre", imagePath: "assets/images/loropeni3.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Escale Gaoua", imagePath: "assets/images/escale.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel Hala", imagePath: "assets/images/gaou.jpg")],
  ),
  SiteTouristique(
    id: "8",
    nom: "Musée Poni de Gaoua",
    image: "assets/images/poni1.jpg",
    description: "Centre de conservation de la riche culture Lobi.",
    attractions: [
      LieuDetail(nom: "", imagePath: "assets/images/ponii1.jpg"),
      LieuDetail(nom: "Habitats traditionnels", imagePath: "assets/images/ponii2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Restaurant du Musée", imagePath: "assets/images/hotelm.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel de la Paix", imagePath: "assets/images/paix.jpg")],
  ),

  // --- RÉGION DU CENTRE & CENTRE-SUD ---
  SiteTouristique(
    id: "9",
    nom: "Cour Royale de Tiébélé",
    image: "assets/images/royale1.jpg",
    description: "Maisons Kasséna décorées de fresques géométriques uniques.",
    attractions: [
      LieuDetail(nom: "Peinture murale", imagePath: "assets/images/tiebele3.jpg"),
      LieuDetail(nom: "Rencontre royale", imagePath: "assets/images/royale1.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Table d'hôte Tiébélé", imagePath: "assets/images/table.jpg")],
    hebergements: [LieuDetail(nom: "Campement Jean-Vier", imagePath: "assets/images/camp.jpg")],
  ),
  SiteTouristique(
    id: "10",
    nom: "Crocodiles de Bazoulé",
    image: "assets/images/crocodile1.jpg",
    description: "Mare sacrée où hommes et crocodiles cohabitent.",
    attractions: [
      LieuDetail(nom: "Photos crocodiles", imagePath: "assets/images/croco1.jpg"),
      LieuDetail(nom: "Contes", imagePath: "assets/images/croco2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Auberge du Crocodile", imagePath: "assets/images/bazoule.jpg")],
    hebergements: [LieuDetail(nom: "Gîte de Bazoulé", imagePath: "assets/images/hotob.jpg")],
  ),
  SiteTouristique(
    id: "11",
    nom: "Sculptures de Laongo",
    image: "assets/images/laongo2.jpg",
    description: "Site artistique où le granite est sculpté à ciel ouvert.",
    attractions: [
      LieuDetail(nom: "Parcours d'art", imagePath: "assets/images/laongo1.jpg"),
      LieuDetail(nom: "Photos", imagePath: "assets/images/laongo3.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Le Jardin de Laongo", imagePath: "assets/images/restaul.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel de Laongo", imagePath: "assets/images/hotol.jpg")],
  ),
  SiteTouristique(
    id: "12",
    nom: "Musée National (Ouaga)",
    image: "assets/images/muse1.jpg",
    description: "Patrimoine matériel et immatériel des 60 ethnies.",
    attractions: [
      LieuDetail(nom: "Expositions", imagePath: "assets/images/national1.jpg"),
      LieuDetail(nom: "Artisanat", imagePath: "assets/images/national2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Le Verdoyant", imagePath: "assets/images/vert1.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel Lancaster", imagePath: "assets/images/hotelo.jpg")],
  ),
  SiteTouristique(
    id: "13",
    nom: "Parc Bangr-Weogo",
    image: "assets/images/weogo2.jpg",
    description: "Forêt urbaine et poumon vert de la capitale.",
    attractions: [
      LieuDetail(nom: "Zoo", imagePath: "assets/images/biche.jpg"),
      LieuDetail(nom: "Randonnée pédestre", imagePath: "assets/images/weogo2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis du Parc", imagePath: "assets/images/bangr.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel Silmandé", imagePath: "assets/images/silmande1.jpg")],
  ),
  SiteTouristique(
    id: "14",
    nom: "Village de Manega",
    image: "assets/images/manega.jpg",
    description: "Musée de la Bendrologie dédié aux traditions africaines.",
    attractions: [
      LieuDetail(nom: "Culture Mossi", imagePath: "assets/images/maneega.jpg"),
      LieuDetail(nom: "Sépultures", imagePath: "assets/images/maneega1.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Snack Manega", imagePath: "assets/images/photo1 (4).jpg")],
    hebergements: [LieuDetail(nom: "Cases de passage", imagePath: "assets/images/hotel3.jpg")],
  ),
  SiteTouristique(
    id: "15",
    nom: "Ranch de Nazinga",
    image: "assets/images/nazinga1.jpg",
    description: "Le meilleur endroit pour voir les éléphants au Burkina.",
    attractions: [
      LieuDetail(nom: "Safari éléphants", imagePath: "assets/images/nazinga2.jpg"),
      LieuDetail(nom: "Pêche", imagePath: "assets/images/nazinga3.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Campement Nazinga", imagePath: "assets/images/campem.jpg")],
    hebergements: [LieuDetail(nom: "Lodge du Ranch", imagePath: "assets/images/logde.jpg")],
  ),

  // --- NORD & SAHEL ---
  SiteTouristique(
    id: "16",
    nom: "Dunes de Oursi",
    image: "assets/images/dune1.jpg",
    description: "Paysage saharien spectaculaire au nord du pays.",
    attractions: [
      LieuDetail(nom: "Coucher de soleil désert", imagePath: "assets/images/ourrsi2.jpg"),
      LieuDetail(nom: "Dromadaire", imagePath: "assets/images/ourrsi3.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis Gorom", imagePath: "assets/images/sud.jpg")],
    hebergements: [LieuDetail(nom: "Campement Oursi", imagePath: "assets/images/camp.jpg")],
  ),
  SiteTouristique(
    id: "17",
    nom: "Gravures de Pobé-Mengao",
    image: "assets/images/rupeste1.jpg",
    description: "Art rupestre ancien gravé sur les collines.",
    attractions: [
      LieuDetail(nom: "Archéologie", imagePath: "assets/images/picture.jpg"),
      LieuDetail(nom: "Vue sur le Sahel", imagePath: "assets/images/rupeste1.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Relais Djibo", imagePath: "assets/images/boboo.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel du Sahel", imagePath: "assets/images/hotol.jpg")],
  ),

  // --- EST & CENTRE-EST ---
  SiteTouristique(
    id: "18",
    nom: "Parc d'Arly",
    image: "assets/images/arly1.jpg",
    description: "Réserve sauvage riche en lions et buffles.",
    attractions: [
      LieuDetail(nom: "Safari photo", imagePath: "assets/images/arly1.jpg"),
      LieuDetail(nom: "Brousse", imagePath: "assets/images/aarly.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Campement d'Arly", imagePath: "assets/images/camp.jpg")],
    hebergements: [LieuDetail(nom: "Hôtel Tapoa", imagePath: "assets/images/hotol.jpg")],
  ),
  SiteTouristique(
    id: "19",
    nom: "Falaise de Gobnangou",
    image: "assets/images/falaise1.jpg",
    description: "Immense muraille naturelle au sud-est.",
    attractions: [
      LieuDetail(nom: "Trekking", imagePath: "assets/images/falaise3.jpg"),
      LieuDetail(nom: "Paysage sauvage", imagePath: "assets/images/falaise2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis Diapaga", imagePath: "assets/images/restau2.jpg")],
    hebergements: [LieuDetail(nom: "Auberge de l'Est", imagePath: "assets/images/herbergement3.jpg")],
  ),
  SiteTouristique(
    id: "20",
    nom: "Potier de Maane",
    image: "assets/images/potier.jpg",
    description: "Village artisanal spécialisé dans la terre cuite.",
    attractions: [
      LieuDetail(nom: "Atelier poterie", imagePath: "assets/images/portier1.jpg"),
      LieuDetail(nom: "Marché jarres", imagePath: "assets/images/portier2.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Relais Kaya", imagePath: "assets/images/restau1.jpg")],
    hebergements: [LieuDetail(nom: "Auberge du Nord", imagePath: "assets/images/hebergement2.jpg")],
  ),

  // --- AUTRES ---
  SiteTouristique(
    id: "21",
    nom: "Barrage de Ziga",
    image: "assets/images/Ziga1.jpg",
    description: "Infrastructure hydraulique majeure et zone de pêche.",
    attractions: [
      LieuDetail(nom: "Pique-nique", imagePath: "assets/images/ziga1.jpg"),
      LieuDetail(nom: "Pêche artisanale", imagePath: "assets/images/zigaa1.jpg"),
    ],
    restaurants: [LieuDetail(nom: "Maquis Ziga", imagePath: "assets/images/photo1.jpg")],
    hebergements: [LieuDetail(nom: "Camping local", imagePath: "assets/images/hebergement2.jpg")],
  ),
  SiteTouristique(
    id: "22",
    nom: "Place des Cinéastes",
    image: "assets/images/memorial1.jpg",
    description: "Monument dédié au FESPACO au cœur de Ouagadougou.",
    attractions: [
      LieuDetail(nom: "Histoire du cinéma", imagePath: "assets/images/memorial.jpg"),
      LieuDetail(nom: "Statues", imagePath: "assets/images/memorial1.jpg"),
    ],
    restaurants: [
      LieuDetail(nom: "Eau Vive", imagePath: "assets/images/photo1 (1).jpg"),
      LieuDetail(nom: "Gondole", imagePath: "assets/images/photo1 (2).jpg"),
    ],
    hebergements: [LieuDetail(nom: "Hôtel Azalaï", imagePath: "assets/images/hebergement1.jpg")],
  ),
];