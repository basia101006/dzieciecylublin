import 'package:latlong2/latlong.dart';

class Seller {
  const Seller({
    required this.id,
    required this.name,
    required this.district,
    required this.avatarColor,
    this.avatarImage,
  });

  final String id;
  final String name;
  final String district;
  final int avatarColor;
  final String? avatarImage;

  String get initial => name.split(' ').map((n) => n[0]).take(2).join();

  static List<Seller> get fakeSellers => [
        Seller(id: 's1', name: 'Anna K.', district: 'Sławinek', avatarColor: 0xFFFF6B35),
        Seller(id: 's2', name: 'Marta W.', district: 'Centrum', avatarColor: 0xFFA8D5BA),
        Seller(id: 's3', name: 'Kasia M.', district: 'Wrotków', avatarColor: 0xFFFF9F1C),
        Seller(id: 's4', name: 'Ewa P.', district: 'Czuby', avatarColor: 0xFFFF6B35),
        Seller(id: 's5', name: 'Monika L.', district: 'Abramowice', avatarColor: 0xFFA8D5BA),
        Seller(id: 's6', name: 'Paulina S.', district: 'Bronowice', avatarColor: 0xFFFF9F1C),
        Seller(id: 's7', name: 'Tomek K.', district: 'Dziesiąta', avatarColor: 0xFFFF6B35),
      ];

  static Seller? byId(String id) {
    try {
      return fakeSellers.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }
}

class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.price,
    required this.isFree,
    required this.district,
    required this.category,
    required this.imageUrl,
    required this.sellerId,
    required this.timeAgo,
    required this.distance,
    this.description,
    this.location,
  });

  final String id;
  final String title;
  final int price;
  final bool isFree;
  final String district;
  final String category;
  final String imageUrl;
  final String sellerId;
  final String timeAgo;
  final String distance;
  final String? description;
  final LatLng? location;

  String get formattedPrice => isFree ? 'ZA DARMO' : '${price} zł';

  Color get priceColor => isFree
      ? const Color(0xFF2E7D32)
      : const Color(0xFF2D2A26);

  Seller? get seller => Seller.byId(sellerId);

  static List<Listing> get fakeListings => [
        Listing(
          id: '1',
          title: 'Wózek 3w1 Cybex Priam',
          price: 450,
          isFree: false,
          district: 'slawinek',
          category: 'Wózki',
          imageUrl: 'assets/fake/stroller1.jpg',
          sellerId: 's1',
          timeAgo: '15 min temu',
          distance: '1.2 km',
          description: 'Stan bardzo dobry, komplet z adapterami, moskiczką i ręcznikiem. Używany 1 rok.',
          location: const LatLng(51.235, 22.515),
        ),
        Listing(
          id: '2',
          title: 'Ubranka 86/92 mix - 15 szt.',
          price: 0,
          isFree: true,
          district: 'srodmiescie',
          category: 'Ubrania',
          imageUrl: 'assets/fake/clothes1.jpg',
          sellerId: 's2',
          timeAgo: '2 godz.',
          distance: '0.8 km',
          description: 'Body, koszulki, spodnie, bluzy. Wszystko czyste, bez dziur. Odbiór dzisiaj.',
          location: const LatLng(51.247, 22.569),
        ),
        Listing(
          id: '3',
          title: 'Krzesło do karmienia IKEA POÄNG',
          price: 120,
          isFree: false,
          district: 'wrotkow',
          category: 'Sprzęt',
          imageUrl: 'assets/fake/chair1.jpg',
          sellerId: 's3',
          timeAgo: '1 dzień',
          distance: '2.1 km',
          description: 'Klasyczne krzesło z poduszką. Łatwe do prania. Bardzo wygodne do karmienia w nocy.',
          location: const LatLng(51.268, 22.590),
        ),
        Listing(
          id: '4',
          title: 'Manetka edukacyjna Tiny Love',
          price: 35,
          isFree: false,
          district: 'czuby',
          category: 'Zabawki',
          imageUrl: 'assets/fake/mat1.jpg',
          sellerId: 's4',
          timeAgo: '3 godz.',
          distance: '1.5 km',
          description: 'Z głośnikiem, lustrem, haczykami na zabawki. Działa na baterie. Stan dobry.',
          location: const LatLng(51.257, 22.613),
        ),
        Listing(
          id: '5',
          title: 'Kocyk bambusowy 2x (biały, beżowy)',
          price: 0,
          isFree: true,
          district: 'abramowice',
          category: 'Tekstylia',
          imageUrl: 'assets/fake/blanket1.jpg',
          sellerId: 's5',
          timeAgo: '5 godz.',
          distance: '3.2 km',
          description: 'Miagkie, przepuszczalne, idealne na lato. 120x120 cm. Prywatne.',
          location: const LatLng(51.279, 22.544),
        ),
        Listing(
          id: '6',
          title: 'Buty pierwsze 19/20 Bartek',
          price: 45,
          isFree: false,
          district: 'slawinek',
          category: 'Buty',
          imageUrl: 'assets/fake/shoes1.jpg',
          sellerId: 's1',
          timeAgo: '1 dzień',
          distance: '1.1 km',
          description: 'Skórzane, miękkie podeszwy, zapinane na rzepy. Noszone sezon. Stan dobry.',
          location: const LatLng(51.234, 22.512),
        ),
        Listing(
          id: '7',
          title: 'Fotelik samochodowy Maxi-Cosi Pearl',
          price: 380,
          isFree: false,
          district: 'srodmiescie',
          category: 'Fotelik',
          imageUrl: 'assets/fake/seat1.jpg',
          sellerId: 's2',
          timeAgo: '4 godz.',
          distance: '0.5 km',
          description: 'Isofix, do 4 lat, regulacja nogawki i pogłówka. Bezwypadkowy. Bezpieczny.',
          location: const LatLng(51.246, 22.568),
        ),
        Listing(
          id: '8',
          title: 'Zestaw do kąpieli + chusty tetraowe',
          price: 0,
          isFree: true,
          district: 'wrotkow',
          category: 'Kąpiel',
          imageUrl: 'assets/fake/bath1.jpg',
          sellerId: 's3',
          timeAgo: '2 dni',
          distance: '2.3 km',
          description: 'Wannka z wtykiem, termometr, 5 chust tetrowych. Wszystko czyste.',
          location: const LatLng(51.267, 22.589),
        ),
        Listing(
          id: '9',
          title: 'Lalekarka drewniana 3 piętra',
          price: 180,
          isFree: false,
          district: 'bronowice',
          category: 'Zabawki',
          imageUrl: 'assets/fake/dollhouse1.jpg',
          sellerId: 's6',
          timeAgo: '3 dni',
          distance: '4.1 km',
          description: 'Solidna, drewniana, z meblami. Wysoka 110 cm. Idealna na lalki Barbie.',
          location: const LatLng(51.230, 22.525),
        ),
        Listing(
          id: '10',
          title: 'Kociki emalowane 3 szt. (niebieski, biały, szary)',
          price: 60,
          isFree: false,
          district: 'dziesiata',
          category: 'Kuchnia',
          imageUrl: 'assets/fake/enamel1.jpg',
          sellerId: 's7',
          timeAgo: '4 dni',
          distance: '5.2 km',
          description: 'Klasyczne kociki polskie. Niezastąpione do gotowania kasz, zup. Trwałe.',
          location: const LatLng(51.218, 22.580),
        ),
        Listing(
          id: '11',
          title: 'Śpiwór z nogawkami 6-18m TOG 2.5',
          price: 25,
          isFree: false,
          district: 'czuby',
          category: 'Tekstylia',
          imageUrl: 'assets/fake/sleepbag1.jpg',
          sellerId: 's4',
          timeAgo: '5 dni',
          distance: '1.8 km',
          description: 'Bawełna organiczna, certyfikowana. Rewersy na całej długości. Ciepły na zimę.',
          location: const LatLng(51.258, 22.615),
        ),
        Listing(
          id: '12',
          title: 'Autosedziko 15-36kg Britax Römer',
          price: 290,
          isFree: false,
          district: 'abramowice',
          category: 'Fotelik',
          imageUrl: 'assets/fake/booster1.jpg',
          sellerId: 's5',
          timeAgo: '1 tydzień',
          distance: '3.5 km',
          description: 'ISOFIX, SICT, regulacja pogłówka 11-stopniowa. Testy ADAC bardzo dobre.',
          location: const LatLng(51.280, 22.545),
        ),
      ];

  static List<Listing> forDistrict(String districtId) {
    if (districtId == 'all' || districtId == 'wszystkie') {
      return fakeListings;
    }
    return fakeListings.where((l) => l.district == districtId).toList();
  }
}

final districtChips = [
  'Wszystkie',
  'Śródmieście',
  'Sławinek',
  'Wrotków',
  'Czuby',
  'Abramowice',
  'Bronowice',
  'Dziesiąta',
];

const districtChipToId = {
  'Wszystkie': 'all',
  'Śródmieście': 'srodmiescie',
  'Sławinek': 'slawinek',
  'Wrotków': 'wrotkow',
  'Czuby': 'czuby',
  'Abramowice': 'abramowice',
  'Bronowice': 'bronowice',
  'Dziesiąta': 'dziesiata',
};