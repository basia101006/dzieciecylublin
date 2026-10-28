import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';

/// Ekran platformy sprzedażowej: wyszukiwarka, ogłoszenia z okolicy
/// oraz dolna nawigacja (Obserwowane, Dodaj ogłoszenie, Czat, Profil).
class SellScreen extends StatelessWidget {
  const SellScreen({
    super.key,
    required this.onOpenProfile,
    required this.onOpenChat,
    required this.onOpenMyListings,
  });

  /// Profil otwierany z dolnej nawigacji. Przekazywane z warstwy `app`, aby
  /// feature `home` nie importował bezpośrednio feature `profiles`.
  final VoidCallback onOpenProfile;

  /// Czat otwierany z dolnej nawigacji.
  final VoidCallback onOpenChat;

  /// Lista ogłoszeń użytkownika otwierana z kafelka nad ogłoszeniami.
  final VoidCallback onOpenMyListings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Platforma Sprzedażowa',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SearchBar(),
          const SizedBox(height: 16),
          _MyListingsEntryCard(onTap: onOpenMyListings),
          const SizedBox(height: 20),
          const _SectionHeader(
            title: 'Nowe ogłoszenia z okolicy',
            subtitle: '2 km od Ciebie',
          ),
          const SizedBox(height: 12),
          const _DistanceFilters(),
          const SizedBox(height: 16),
          const _ListingCard(
            title: 'Wózek dziecięcy 3w1',
            price: '350 zł',
            distance: '0,8 km • Śródmieście',
            icon: Icons.child_care,
          ),
          const _ListingCard(
            title: 'Klocki LEGO Duplo',
            price: '45 zł',
            distance: '1,2 km • Lublin Północny',
            icon: Icons.toys,
          ),
          const _ListingCard(
            title: 'Fotelik samochodowy',
            price: '120 zł',
            distance: '1,7 km • Czuby',
            icon: Icons.event_seat,
          ),
          const _ListingCard(
            title: 'Zabawki drewniane',
            price: '60 zł',
            distance: '2,0 km • LSM',
            icon: Icons.extension,
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        onOpenProfile: onOpenProfile,
        onOpenChat: onOpenChat,
      ),
    );
  }
}

class _MyListingsEntryCard extends StatelessWidget {
  const _MyListingsEntryCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.myListingsTitle,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.myListingsEntrySubtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Szukaj po tytule, cenie, dzielnicy...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.camera_alt_outlined),
                tooltip: 'Szukaj po zdjęciu',
                onPressed: () {},
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          child: IconButton(
            icon: const Icon(Icons.notifications_none),
            tooltip: 'Powiadomienia',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _DistanceFilters extends StatelessWidget {
  const _DistanceFilters();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: const [
        Chip(
          label: Text('2 km'),
          backgroundColor: Colors.blue,
          labelStyle: TextStyle(color: Colors.white),
          side: BorderSide.none,
        ),
        Chip(
          label: Text('5 km'),
          backgroundColor: Colors.white,
          labelStyle: TextStyle(color: Colors.black87),
          side: BorderSide.none,
        ),
        Chip(
          label: Text('10 km'),
          backgroundColor: Colors.white,
          labelStyle: TextStyle(color: Colors.black87),
          side: BorderSide.none,
        ),
      ],
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({
    required this.title,
    required this.price,
    required this.distance,
    required this.icon,
  });

  final String title;
  final String price;
  final String distance;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.blue, size: 32),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      distance,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.onOpenProfile,
    required this.onOpenChat,
  });

  final VoidCallback onOpenProfile;
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      currentIndex: 0,
      onTap: (index) {
        switch (index) {
          case 2:
            onOpenChat();
          case 3:
            onOpenProfile();
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.favorite_border),
          label: l10n.sellNavWatched,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.add_circle_outline),
          label: l10n.sellNavAddListing,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.chat_bubble_outline),
          label: l10n.sellNavChat,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: l10n.sellNavProfile,
        ),
      ],
    );
  }
}
