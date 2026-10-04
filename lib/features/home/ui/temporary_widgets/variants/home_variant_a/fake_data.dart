import 'package:latlong2/latlong.dart';

class District {
  const District({
    required this.id,
    required this.name,
    required this.listingsCount,
    required this.center,
    required this.bounds,
  });

  final String id;
  final String name;
  final int listingsCount;
  final LatLng center;
  final List<LatLng> bounds;

  static List<District> get fakeDistricts => [
        District(
          id: 'srodmiescie',
          name: 'Śródmieście',
          listingsCount: 12,
          center: const LatLng(51.2465, 22.5684),
          bounds: [
            const LatLng(51.240, 22.555),
            const LatLng(51.255, 22.555),
            const LatLng(51.255, 22.585),
            const LatLng(51.240, 22.585),
          ],
        ),
        District(
          id: 'slawinek',
          name: 'Sławinek',
          listingsCount: 8,
          center: const LatLng(51.2342, 22.5123),
          bounds: [
            const LatLng(51.228, 22.500),
            const LatLng(51.242, 22.500),
            const LatLng(51.242, 22.528),
            const LatLng(51.228, 22.528),
          ],
        ),
        District(
          id: 'wrotkow',
          name: 'Wrotków',
          listingsCount: 5,
          center: const LatLng(51.2678, 22.5891),
          bounds: [
            const LatLng(51.260, 22.575),
            const LatLng(51.278, 22.575),
            const LatLng(51.278, 22.605),
            const LatLng(51.260, 22.605),
          ],
        ),
        District(
          id: 'czuby',
          name: 'Czuby',
          listingsCount: 3,
          center: const LatLng(51.2567, 22.6123),
          bounds: [
            const LatLng(51.250, 22.600),
            const LatLng(51.265, 22.600),
            const LatLng(51.265, 22.628),
            const LatLng(51.250, 22.628),
          ],
        ),
        District(
          id: 'abramowice',
          name: 'Abramowice',
          listingsCount: 7,
          center: const LatLng(51.2789, 22.5432),
          bounds: [
            const LatLng(51.272, 22.530),
            const LatLng(51.290, 22.530),
            const LatLng(51.290, 22.560),
            const LatLng(51.272, 22.560),
          ],
        ),
        District(
          id: 'bronowice',
          name: 'Bronowice',
          listingsCount: 4,
          center: const LatLng(51.2289, 22.5234),
          bounds: [
            const LatLng(51.220, 22.510),
            const LatLng(51.240, 22.510),
            const LatLng(51.240, 22.540),
            const LatLng(51.220, 22.540),
          ],
        ),
        District(
          id: 'dziesiata',
          name: 'Dziesiąta',
          listingsCount: 6,
          center: const LatLng(51.2156, 22.5789),
          bounds: [
            const LatLng(51.208, 22.565),
            const LatLng(51.225, 22.565),
            const LatLng(51.225, 22.595),
            const LatLng(51.208, 22.595),
          ],
        ),
      ];
}

class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.price,
    required this.isFree,
    required this.districtId,
    required this.category,
    required this.imageUrl,
    required this.location,
    this.description,
    this.sellerName,
  });

  final String id;
  final String title;
  final int price;
  final bool isFree;
  final String districtId;
  final String category;
  final String imageUrl;
  final LatLng location;
  final String? description;
  final String? sellerName;

  String get formattedPrice => isFree ? 'ZA DARMO' : '${price} zł';

  Color get priceColor => isFree
      ? const Color(0xFF2E7D32)
      : const Color(0xFF1A1A1A);

  static List<Listing> get fakeListings => [
        Listing(
          id: '1',
          title: 'Wózek 3w1 Cybex Priam',
          price: 450,
          isFree: false,
          districtId: 'slawinek',
          category: 'Wózki',
          imageUrl: 'assets/fake/stroller1.jpg',
          location: const LatLng(51.235, 22.515),
          description: 'Stan bardzo dobry, komplet z adapterami, moskiczką i ręcznikiem. Używany 1 rok.',
          sellerName: 'Anna K.',
        ),
        Listing(
          id: '2',
          title: 'Ubranka 86/92 mix - 15 szt.',
          price: 0,
          isFree: true,
          districtId: 'srodmiescie',
          category: 'Ubrania',
          imageUrl: 'assets/fake/clothes1.jpg',
          location: const LatLng(51.247, 22.569),
          description: 'Body, koszulki, spodnie, bluzy. Wszystko czyste, bez dziur. Odbiór dzisiaj.',
          sellerName: 'Marta W.',
        ),
        Listing(
          id: '3',
          title: 'Krzesło do karmienia IKEA POÄNG',
          price: 120,
          isFree: false,
          districtId: 'wrotkow',
          category: 'Sprzęt',
          imageUrl: 'assets/fake/chair1.jpg',
          location: const LatLng(51.268, 22.590),
          description: 'Klasyczne krzesło z poduszką. Łatwe do prania. Bardzo wygodne do karmienia w nocy.',
          sellerName: 'Kasia M.',
        ),
        Listing(
          id: '4',
          title: 'Manetka edukacyjna Tiny Love',
          price: 35,
          isFree: false,
          districtId: 'czuby',
          category: 'Zabawki',
          imageUrl: 'assets/fake/mat1.jpg',
          location: const LatLng(51.257, 22.613),
          description: 'Z głośnikiem, lustrem, haczykami na zabawki. Działa na baterie. Stan dobry.',
          sellerName: 'Ewa P.',
        ),
        Listing(
          id: '5',
          title: 'Kocyk bambusowy 2x (biały, beżowy)',
          price: 0,
          isFree: true,
          districtId: 'abramowice',
          category: 'Tekstylia',
          imageUrl: 'assets/fake/blanket1.jpg',
          location: const LatLng(51.279, 22.544),
          description: 'Miagkie, przepuszczalne, idealne na lato. 120x120 cm. Prywatne.',
          sellerName: 'Monika L.',
        ),
        Listing(
          id: '6',
          title: 'Buty pierwsze 19/20 Bartek',
          price: 45,
          isFree: false,
          districtId: 'slawinek',
          category: 'Buty',
          imageUrl: 'assets/fake/shoes1.jpg',
          location: const LatLng(51.234, 22.512),
          description: 'Skórzane, miękkie podeszwy, zapinane na rzepy. Noszone sezon. Stan dobry.',
          sellerName: 'Anna K.',
        ),
        Listing(
          id: '7',
          title: 'Fotelik samochodowy Maxi-Cosi Pearl',
          price: 380,
          isFree: false,
          districtId: 'srodmiescie',
          category: 'Fotelik',
          imageUrl: 'assets/fake/seat1.jpg',
          location: const LatLng(51.246, 22.568),
          description: 'Isofix, do 4 lat, regulacja nogawki i pogłowiek. Bezwypadkowy. Bezpieczny.',
          sellerName: 'Marta W.',
        ),
        Listing(
          id: '8',
          title: 'Zestaw do kąpieli + chusty tetraowe',
          price: 0,
          isFree: true,
          districtId: 'wrotkow',
          category: 'Kąpiel',
          imageUrl: 'assets/fake/bath1.jpg',
          location: const LatLng(51.267, 22.589),
          description: 'Wannka z wtykiem, termometr, 5 chust tetrowych. Wszystko czyste.',
          sellerName: 'Kasia M.',
        ),
        Listing(
          id: '9',
          title: 'Lalekarka drewniana 3 piętra',
          price: 180,
          isFree: false,
          districtId: 'bronowice',
          category: 'Zabawki',
          imageUrl: 'assets/fake/dollhouse1.jpg',
          location: const LatLng(51.230, 22.525),
          description: 'Solidna, drewniana, z meblami. Wysoka 110 cm. Idealna na lalki Barbie.',
          sellerName: 'Paulina S.',
        ),
        Listing(
          id: '10',
          title: 'Kociki emalowane 3 szt. (niebieski, biały, szary)',
          price: 60,
          isFree: false,
          districtId: 'dziesiata',
          category: 'Kuchnia',
          imageUrl: 'assets/fake/enamel1.jpg',
          location: const LatLng(51.218, 22.580),
          description: 'Klasyczne kociki polskie. Niezastąpione do gotowania kasz, zup. Trwałe.',
          sellerName: 'Tomek K.',
        ),
        Listing(
          id: '11',
          title: 'Śpiwór z nogawkami 6-18m TOG 2.5',
          price: 25,
          isFree: false,
          districtId: 'czuby',
          category: 'Tekstylia',
          imageUrl: 'assets/fake/sleepbag1.jpg',
          location: const LatLng(51.258, 22.615),
          description: 'Bawełna organiczna, certyfikowana. Rewersy na całej długości. Ciepły na zimę.',
          sellerName: 'Ewa P.',
        ),
        Listing(
          id: '12',
          title: 'Autosedziko 15-36kg Britax Römer',
          price: 290,
          isFree: false,
          districtId: 'abramowice',
          category: 'Fotelik',
          imageUrl: 'assets/fake/booster1.jpg',
          location: const LatLng(51.280, 22.545),
          description: 'ISOFIX, SICT, regulacja pogłówka 11-stopniowa. Testy ADAC bardzo dobre.',
          sellerName: 'Monika L.',
        ),
      ];

  static List<Listing> forDistrict(String districtId) {
    return fakeListings.where((l) => l.districtId == districtId).toList();
  }
}