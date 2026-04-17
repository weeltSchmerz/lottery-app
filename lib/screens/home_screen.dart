// screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/number_ball.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    final game = context.watch<GameProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      body: Column(
        children: [
          _buildHeader(game),

          
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildNumberGridCard(game),
                      const SizedBox(height: 16),
                      _buildYourNumbers(game),
                      const SizedBox(height: 20),
                      _buildActionButtons(game),
                      const SizedBox(height: 20),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── Header ─────────────────────────────────────────────

  Widget _buildHeader(GameProvider game) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF1565C0)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
  width: double.infinity,
  child: Stack(
    alignment: Alignment.center,
    children: [
      // ✅ Centered text
      const Text(
        'Hello, User 👋',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),

      
      Positioned(
        right: 0,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.notifications_outlined,
            color: Colors.white,
            size: 22,
          ),
        ),
      ),
    ],
  ),
),

              const SizedBox(height: 14),

              
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.monetization_on,
                        color: Colors.amber, size: 18),
                    const SizedBox(width: 8),

                    
                    Selector<GameProvider, double>(
                      selector: (_, g) => g.walletBalance,
                      builder: (_, balance, __) {
                        return Text(
                          'Wallet: \$${balance.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Number Grid ───────────────────────────────────────

  Widget _buildNumberGridCard(GameProvider game) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Pick Your Numbers',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                '${game.selectedNumbers.length}/${GameProvider.maxSelection}',
              ),
            ],
          ),
          const SizedBox(height: 12),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 50,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 8,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (_, i) {
              final number = i + 1;
              final selected = game.isSelected(number);

              return GestureDetector(
                // ✅ UX LIMIT FIX
                onTap: () {
                  if (selected ||
                      game.selectedNumbers.length <
                          GameProvider.maxSelection) {
                    game.toggleNumber(number);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Max 5 numbers allowed'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF1565C0)
                        : const Color(0xFFF0F4FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '$number',
                      style: TextStyle(
                        color:
                            selected ? Colors.white : Colors.black,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Selected Numbers ──────────────────────────────────

  Widget _buildYourNumbers(GameProvider game) {
    final sorted = [...game.selectedNumbers]..sort();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Your Numbers',
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        sorted.isEmpty
            ? const Text('Select numbers above')
            : Row(
                children: sorted
                    .map((n) => Padding(
                          padding:
                              const EdgeInsets.only(right: 8),
                          child: NumberBall(
                              number: n,
                              isGold: true,
                              size: 46),
                        ))
                    .toList(),
              ),
      ],
    );
  }

  // ── Buttons ───────────────────────────────────────────

  Widget _buildActionButtons(GameProvider game) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amberAccent,
              foregroundColor: Colors.black,
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontStyle: FontStyle.normal,
              ),
              
            ),
            onPressed: game.canBuyTicket
                ? () {
                    if (game.winningNumbers.isEmpty) {
                      game.generateWinningNumbers();
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              const ResultScreen()),
                    );
                  }
                : null,
            child: Text('Buy Ticket'),

          
            
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontStyle: FontStyle.normal,
              ),
              
            ),
            
            onPressed: () {
              if (game.winningNumbers.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          const ResultScreen()),
                );
              } else {
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(
                  content: Text('Buy ticket first'),
                ));
              }
            },
            child: const Text('View Results'),
          ),
        ),
      ],
    );
  }

  // ── Bottom Nav ────────────────────────────────────────

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _navIndex,
      onTap: (i) {
        if (i == _navIndex) return;

        setState(() => _navIndex = i);

        switch (i) {
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const ResultScreen()),
            );
            break;

          case 2:
            
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events),
            label: 'Results'),
        BottomNavigationBarItem(
            icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
