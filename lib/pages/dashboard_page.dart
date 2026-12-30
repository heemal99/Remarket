import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const Color darkGreen = Color(0xFF145A35);
  static const Color mintGreen = Color(0xFF7CE8A5);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _buildHome(),
            _buildBrowse(),
            _buildSell(),
            _buildMessages(),
            _buildReEco(),
          ],
        ),
      ),
      // Bottom navigation
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            height: 68,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
                _buildNavItem(
                  1,
                  Icons.explore_outlined,
                  Icons.explore,
                  'Browse',
                ),
                _buildSellNavButton(),
                _buildNavItem(
                  3,
                  Icons.chat_bubble_outline,
                  Icons.chat_bubble,
                  'Messages',
                ),
                _buildNavItem(4, Icons.eco_outlined, Icons.eco, 'Re Eco'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
  ) {
    final bool isSelected = selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : Icon,
              color: isSelected ? darkGreen : const Color(0xFF5F6A63),
              size: 24,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? darkGreen : const Color(0xFF5F6A63),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSellNavButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = 2;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.translate(
            offset: const Offset(0, -10),
            child: Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                color: darkGreen,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: darkGreen.withValues(alpha: 0.35),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -8),
            child: Text(
              'Sell',
              style: TextStyle(
                fontSize: 11,
                fontWeight: selectedIndex == 2
                    ? FontWeight.w700
                    : FontWeight.w500,
                color: selectedIndex == 2 ? darkGreen : const Color(0xFF5F6A63),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //tab 1 - home dashboard
  Widget _buildHome() {
    final products = [
      {
        'badge': 'Verified',
        'badgeColor': const Color(0xFFBDF5CF),
        'title': 'Suede Bomber Jacket',
        'Price': 'NPR 2,500',
        'location': 'Pulchowk',
        'status': 'Active',
        'Icon': Icons.checkroom,
        'ImageBg': const Color(0xFFE8D5BE),
      },
      {
        'badge': 'Like New',
        'badgeColor': Colors.white,
        'title': 'Sony Headphones',
        'Price': 'NPR 18,500',
        'location': 'Thamel',
        'status': 'Escrow',
        'Icon': Icons.headphones,
        'ImageBg': const Color(0xFFDCE1E3),
      },
      {
        'badge': 'Good',
        'badgeColor': const Color(0xFFBDF5CF),
        'title': 'Fantech Keyboard',
        'Price': 'NPR 6,200',
        'location': 'Patan',
        'status': 'Active',
        'Icon': Icons.keyboard,
        'ImageBg': const Color(0xFFD9E4EC),
      },
      {
        'badge': 'Like New',
        'badgeColor': const Color(0xFFBDF5CF),
        'title': 'Hardwood Table',
        'price': 'NPR 4,800',
        'location': 'Baneshwor',
        'status': 'Active',
        'icon': Icons.table_restaurant,
        'imageBg': const Color(0xFFEBE2D3),
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // top header - Remarket np, location, bell and profile
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Re Market',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: darkGreen,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFBDF5CF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'NP',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: darkGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: darkGreen,
                      ),
                      SizedBox(width: 2),
                      Text(
                        'Kathmandu,NP',
                        style: TextStyle(fontSize: 11, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No new notifications')),
                  );
                },
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.black87,
                ),
              ),
              const CircleAvatar(
                radius: 18,
                backgroundColor: darkGreen,
                child: Icon(
                  Icons.person_outline,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // searchbar and filter button
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 46,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDEDEA),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.search,
                        color: Colors.black45,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Find Pre loved items in Nepal',
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 46,
                width: 46,
                decoration: const BoxDecoration(
                  color: Color(0xFFEDEDEA),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.tune,
                  color: Colors.black87,
                  size: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          //darkgreen live tracker / circular impact banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.circle,
                            color: mintGreen,
                            size: 8,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Live Tracker',
                            style: TextStyle(
                              color: mintGreen,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      'Circular Impact',
                      style: TextStyle(color: mintGreen, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Give Good Things a Second Life',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Row(
                  children: [
                    Icon(Icons.eco_outlined, color: mintGreen, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '14,919 kg',
                      style: TextStyle(
                        color: mintGreen,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'CO₂ avoided together',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: mintGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Explore Drops ->',
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Row(
                      children: [
                        Icon(Icons.bolt, color: mintGreen, size: 14),
                        SizedBox(width: 2),
                        Text(
                          '630+ added today',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Section Header: Nearby in Valley
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Nearby in Valley',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.circle, size: 7, color: darkGreen),
                    ],
                  ),
                  Text(
                    'Verified community handoffs',
                    style: TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Map view coming soon')),
                  );
                },
                icon: const Icon(
                  Icons.map_outlined,
                  size: 16,
                  color: darkGreen,
                ),
                label: const Text(
                  'Map view',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 2-Column Product Grid (Dummy Data matching Figma)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final item = products[index];
              return _buildProductCard(
                item['badge'] as String,
                item['badgeColor'] as Color,
                item['title'] as String,
                item['price'] as String,
                item['location'] as String,
                item['status'] as String,
                item['icon'] as IconData,
                item['imageBg'] as Color,
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 2: BROWSE
  Widget _buildBrowse() {
    final categories = [
      'Electronics',
      'Fashion',
      'Furniture',
      'Books',
      'Sports',
      'Music',
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _sectionTitle('Browse Categories'),
        const SizedBox(height: 12),
        ...categories.map(
          (cat) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEAEFEA)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  cat,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Icon(Icons.chevron_right, color: darkGreen),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // TAB 3: SELL
  Widget _buildSell() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Sell an Item'),
          const SizedBox(height: 8),
          const Text(
            'List a pre-loved product for your Kathmandu community.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Item title (e.g. Suede Jacket)',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Price in NPR',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Draft saved (dummy mode)')),
                );
              },
              child: const Text(
                'Post Listing',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 4: MESSAGES
  Widget _buildMessages() {
    final chats = [
      ['Aarav Shrestha', 'Is the Sony Headphones still available?', '2m ago'],
      ['Priya Gurung', 'Can we meet at Pulchowk tomorrow?', '1h ago'],
      ['Rohan Thapa', 'Offer accepted for Fantech keyboard.', 'Yesterday'],
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _sectionTitle('Messages'),
        const SizedBox(height: 14),
        ...chats.map(
          (chat) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEAEFEA)),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFE4F1E8),
                  child: Icon(Icons.person, color: darkGreen),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat[0],
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        chat[1],
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  chat[2],
                  style: const TextStyle(fontSize: 10, color: Colors.black45),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // TAB 5: RE-ECO IMPACT
  Widget _buildReEco() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Your Re-Eco Impact'),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: darkGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.eco, color: mintGreen, size: 36),
                SizedBox(height: 12),
                Text(
                  '42.5 kg CO₂ Saved',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'By buying and selling 7 pre-loved items in Nepal.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(
    String badge,
    Color badgeColor,
    String title,
    String price,
    String location,
    String status,
    IconData icon,
    Color imageBg,
  ) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAEFEA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: imageBg,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(14),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      icon,
                      size: 52,
                      color: darkGreen.withValues(alpha: .75),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: darkGreen,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      location,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black45,
                      ),
                    ),
                    Text(
                      status,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: darkGreen,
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

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: darkGreen,
      ),
    );
  }
}
