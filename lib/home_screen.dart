import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on,
                                size: 14, color: Colors.grey[500]),
                            const SizedBox(width: 4),
                            Text(
                              'SAN FRANCISCO, CA',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : Colors.black,
                            ),
                            children: [
                              const TextSpan(text: 'Time for a refill, '),
                              TextSpan(
                                text: 'Alex?',
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark ? const Color(0xFF1A3320) : Colors.white,
                              width: 2,
                            ),
                            image: const DecorationImage(
                              image: NetworkImage(
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuD6lqJ1yavKwcYN-L29KgFtQhlSN7GOAiZh3XwDD9YVoKYV-TewWDgB1n8BEPJPL50o1AciKpyRA5V5CuDo0RSOfZ4eATImfAjh68x4Ex43Itm9ofQpH9WuMaWUcCMoC6R2iKwnggAmaf6m9J4zajTqDaeCLOEDJLkyMC8uFBHb9-p1Y2nVo5Iv1ON0eRhwMkxb4yMN4jc2xQXCEdvuVCVVt4i7UfZLsHCOnZl3Xh5RuhgKRjkeGMnbPn8b_i27NtZXeGL4ooj_g-E'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                              border: Border.all(
                              color: theme.colorScheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1A3320) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            icon: Icon(Icons.search, color: Colors.grey[400]),
                            hintText: 'Find matcha, espresso, boba...',
                            hintStyle: TextStyle(color: Colors.grey[400]),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF374151) : const Color(0xFFE7F3E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.tune,
                        color: isDark ? theme.colorScheme.primary : const Color(0xFF0A2E12),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _CategoryChip(
                      label: 'All',
                      icon: Icons.local_cafe,
                      isSelected: true,
                    ),
                    _CategoryChip(label: 'Coffee', icon: Icons.coffee),
                    _CategoryChip(label: 'Matcha', icon: Icons.emoji_food_beverage),
                    _CategoryChip(label: 'Bubble Tea', icon: Icons.bubble_chart),
                    _CategoryChip(label: 'Juice', icon: Icons.blender),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Featured Shops
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Featured Shops',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 320,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DetailScreen()),
                      ),
                      child: _FeaturedShopCard(
                        title: 'Bean & Leaf',
                        subtitle: 'Award-winning espresso & pastries',
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuD5BPQU1SL5AShpbmVhxqGEC_JHyTjV7NzARcJDxe0jj7OKbBhJjPnEgQIK1E86qKaFjep8FiHgysKbI7Xg_KxwszJ-Dq8xVIWRsDf-u3C7jFYIcaBc22vyMsY7hOk_o7PlvuBSBWzSeQhyhb4qpIwk27ZuR2_4uVSbnvKltxr3vyNOXJsmPUo7nXc4zf858thuwCoZBnL7wRtgt_yAncfnVsC19Qh3V7Y-WPiNsw1NtsoPxkU_qkTDZ4BEUTXeTG5nJct8ogGK7d0',
                        badge: 'Double Points',
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DetailScreen()),
                      ),
                      child: _FeaturedShopCard(
                        title: 'The Daily Grind',
                        subtitle: 'Your local favorite spot',
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuAmC1IW76CE6pNdcCaNCA465l2c5UBsVHWYvQYzp_wSscOCbMwlBTikrocSLEHBRoo_Mse_Tc3Ux7d8IJrY2_D5zl-pnpRQci5Lnp4TxgsYjmabj359adtZ2DIle1LvB8IpAgkvbNLsMC0N2YkLEXpn4wMCbFB22LiyChCgFBfYCDWBe3BmszdHuMmHV-EF_ssvHu1HpaIcEwsd2jaAoTttmW9TrPyc-RTDVSK2gtFJmaPvHENaZcc6H8IgvcEJ01H0osMkFf2w5bc',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Nearby & Collecting
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'Nearby & Collecting',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DetailScreen()),
                      ),
                      child: _NearbyShopItem(
                        title: 'Matcha Mama',
                        location: '123 Green St, Downtown',
                        distance: '0.3 mi',
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuB2XOimIcyzcUb2w0YNO0M3KnkXkVEMLucOg7RhgZk8xpafdHcL8zWTJn2oW9HqRSYaA70loNSJ32YBPTHdzz8_DRfh7_ipShCH7KxIoi5nBj5xZwRDoEQs4qkUSUFBINQnbyLzgZMpe_QLuJUKz04LLjgD_r55tJ11A-hPAkTxguOoqXrFVQZfDgeTnCE7fSTiPPDYO9jqOj5DBjty_E7TaViQquHNDa-asFJkK6zN8_cM18jAiv9gs2bM1ve1Rvv2YyTn_BgCBFM',
                        stamps: 3,
                        maxStamps: 5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _NearbyShopItem(
                      title: 'Blue Bottle',
                      location: '66 Mint Plaza, SoMa',
                      distance: '0.8 mi',
                      imageUrl:
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuB2VpQswHNOueoTHaLK7nCw6sCxDemwZuBtvQMGy-Gp9jyyeNtg9nptb1rtsMKGL5s8aIe8QUC1r-li9RHyR124S3NqM-kmBrzdxgGRGTarMM8hJbJm-O4zyyQqrc5egQ2igYTmqo1y90WrikcBTHuxnBZSQabBic8FYkcq3bZUZ1W1KYg_5Y3dVUC7AwxHmVaTteN8hvo0aRczElW2ghJdnpoLDJg-FaOWh5VdqfcH5mwkqMLrEdQFX2CJPNLubaFYpd5xOjb1sl8',
                      progress: 0.8,
                      stamps: 8,
                      maxStamps: 10,
                    ),
                    const SizedBox(height: 16),
                    _NearbyShopItem(
                      title: 'Teaspoon',
                      location: 'Start your collection!',
                      distance: '1.2 mi',
                      icon: Icons.storefront,
                      isNew: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100), // Bottom nav space
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(bottom: 24, top: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _BottomNavItem(icon: Icons.home, label: 'Home', isSelected: true),
            _BottomNavItem(icon: Icons.account_balance_wallet, label: 'Wallet'),
            _BottomNavItem(icon: Icons.map, label: 'Map'),
            _BottomNavItem(icon: Icons.person, label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;

  const _CategoryChip({
    required this.label,
    required this.icon,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected
            ? theme.colorScheme.primary
            : isDark
                ? const Color(0xFF1A3320)
                : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: !isSelected
            ? Border.all(
                color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
              )
            : null,
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: isSelected ? theme.colorScheme.onPrimary : Colors.grey[600],
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? theme.colorScheme.onPrimary : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedShopCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String? badge;

  const _FeaturedShopCard({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[200],
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: badge != null
                          ? theme.colorScheme.primary
                          : Colors.white.withOpacity(0.2),
                      foregroundColor: badge != null
                          ? theme.colorScheme.onPrimary
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      badge != null ? 'Collect Points' : 'View Details',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NearbyShopItem extends StatelessWidget {
  final String title;
  final String location;
  final String distance;
  final String? imageUrl;
  final IconData? icon;
  final int? stamps;
  final int? maxStamps;
  final double? progress;
  final bool isNew;

  const _NearbyShopItem({
    required this.title,
    required this.location,
    required this.distance,
    this.imageUrl,
    this.icon,
    this.stamps,
    this.maxStamps,
    this.progress,
    this.isNew = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A3320) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE7F3E9).withOpacity(0.5),
        ),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF111827) : const Color(0xFFE7F3E9),
                  borderRadius: BorderRadius.circular(16),
                  image: imageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(imageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: icon != null
                    ? Icon(icon, color: Colors.grey[400], size: 30)
                    : null,
              ),
              if (stamps != null)
                Positioned(
                  bottom: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1A3320) : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: progress != null ? Colors.orange : theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          stamps.toString(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: progress != null ? Colors.white : theme.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      distance,
                      style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                    ),
                  ],
                ),
                Text(
                  location,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
                const SizedBox(height: 8),
                if (stamps != null && maxStamps != null)
                  Row(
                    children: [
                      if (progress == null)
                        ...List.generate(maxStamps!, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 4.0),
                            child: Icon(
                              Icons.verified,
                              size: 16,
                              color: index < stamps!
                                  ? theme.colorScheme.primary
                                  : isDark
                                      ? Colors.grey[800]
                                      : Colors.grey[200],
                            ),
                          );
                        }),
                      if (progress != null)
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[100],
                              color: Colors.orange,
                              minHeight: 8,
                            ),
                          ),
                        ),
                      if (progress != null) const SizedBox(width: 8),
                      Text(
                        '$stamps/$maxStamps Stamps',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                if (isNew)
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      children: [
                        Text(
                          'Start Collecting',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Icon(Icons.arrow_forward,
                            size: 14, color: theme.colorScheme.primary),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected ? theme.colorScheme.primary : Colors.grey[500];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 26),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
