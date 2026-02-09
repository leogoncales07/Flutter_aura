import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedMood = -1;

  final List<_MoodItem> _moods = const [
    _MoodItem(emoji: '😊', label: 'Feliz'),
    _MoodItem(emoji: '😰', label: 'Ansioso'),
    _MoodItem(emoji: '😢', label: 'Triste'),
    _MoodItem(emoji: '😐', label: 'Neutro'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 18),
              _buildEmotionalCard(context, colorScheme),
              const SizedBox(height: 18),
              Expanded(child: _buildQuickAccessGrid(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final textStyle = GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700);
    return Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: Colors.grey.shade200,
          child: Text('A', style: GoogleFonts.nunito(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.black87)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Olá, Alice', style: textStyle),
              const SizedBox(height: 2),
              Text('Bom dia — como você está hoje?', style: GoogleFonts.nunito(fontSize: 14, color: Colors.black54)),
            ],
          ),
        ),
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
              color: Theme.of(context).colorScheme.primary,
            ),
            Positioned(
              right: 8,
              top: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.redAccent.withOpacity(0.25), blurRadius: 6, spreadRadius: 0.5)]),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _buildEmotionalCard(BuildContext context, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colorScheme.primary.withOpacity(0.95), colorScheme.secondary.withOpacity(0.95)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 18, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Como você se sente hoje?', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 12),
          SizedBox(
            height: 72,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _moods.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final mood = _moods[index];
                final selected = _selectedMood == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedMood = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? Colors.white.withOpacity(0.18) : Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white.withOpacity(selected ? 0.25 : 0.08), width: selected ? 1.5 : 1),
                      boxShadow: selected ? [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 6))] : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedScale(
                          scale: selected ? 1.18 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Text(mood.emoji, style: const TextStyle(fontSize: 28)),
                        ),
                        const SizedBox(height: 6),
                        Text(mood.label, style: GoogleFonts.nunito(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _buildQuickAccessGrid(BuildContext context) {
    final items = [
      _QuickAccessItem(title: 'Novo Diagnóstico', icon: Icons.edit_rounded, color: Colors.pink.shade50),
      _QuickAccessItem(title: 'Histórico', icon: Icons.history_rounded, color: Colors.blue.shade50),
      _QuickAccessItem(title: 'Meditação', icon: Icons.self_improvement_rounded, color: Colors.green.shade50),
      _QuickAccessItem(title: 'Falar com Especialista', icon: Icons.headset_mic_rounded, color: Colors.purple.shade50),
    ];

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 4 / 3,
      physics: const BouncingScrollPhysics(),
      children: items.map((it) => _buildQuickCard(context, it)).toList(),
    );
  }

  Widget _buildQuickCard(BuildContext context, _QuickAccessItem item) {
    return Material(
      color: item.color,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: const Offset(0, 6))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.white,
                child: Icon(item.icon, color: Colors.black87, size: 22),
              ),
              const Spacer(),
              Text(item.title, style: GoogleFonts.nunito(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.black87)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoodItem {
  final String emoji;
  final String label;
  const _MoodItem({required this.emoji, required this.label});
}

class _QuickAccessItem {
  final String title;
  final IconData icon;
  final Color color;
  const _QuickAccessItem({required this.title, required this.icon, required this.color});
}
