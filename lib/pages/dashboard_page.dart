import 'package:flutter/material.dart';

import '../config/pokemon_palette.dart';
import 'add_monster_page.dart';
import 'delete_monster_page.dart';
import 'edit_monsters_page.dart';
import 'map_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = <_DashboardAction>[
      _DashboardAction(
        title: 'Add Monsters',
        description: 'Create a monster with map location, radius, and image.',
        icon: Icons.add_circle_outline,
        color: const Color(0xFF2E7D32),
        destinationBuilder: (_) => const AddMonsterPage(),
      ),
      _DashboardAction(
        title: 'Edit Monsters',
        description: 'Load existing monsters and update their details.',
        icon: Icons.edit_outlined,
        color: const Color(0xFF1565C0),
        destinationBuilder: (_) => const EditMonstersPage(),
      ),
      _DashboardAction(
        title: 'Delete Monsters',
        description: 'Remove unwanted monsters from the backend list.',
        icon: Icons.delete_outline,
        color: const Color(0xFFC62828),
        destinationBuilder: (_) => const DeleteMonsterPage(),
      ),
      _DashboardAction(
        title: 'Show Monster Map',
        description: 'Display every saved monster marker and spawn radius.',
        icon: Icons.map_outlined,
        color: const Color(0xFF6A1B9A),
        destinationBuilder: (_) => const MapPage(),
      ),
    ];

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Monster Control Center')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 620 ? 2 : 1;
            final childAspectRatio = crossAxisCount == 2 ? 1.35 : 1.5;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: const LinearGradient(
                        colors: [PokemonPalette.red, PokemonPalette.blue],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: PokemonPalette.yellow.withAlpha(160),
                        width: 1.4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: PokemonPalette.blue.withAlpha(70),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -28,
                          right: -28,
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: PokemonPalette.yellow.withAlpha(80),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -44,
                          left: -54,
                          child: Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(55),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'HAUMonsters Finals App',
                              style: textTheme.titleMedium?.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Manage monsters, adjust spawn points, and verify the map in one place.',
                              style: textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: GridView.builder(
                      itemCount: actions.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: childAspectRatio,
                      ),
                      itemBuilder: (context, index) {
                        final action = actions[index];
                        return _DashboardCard(action: action);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.action});

  final _DashboardAction action;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: PokemonPalette.borderBlue.withAlpha(140),
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: action.destinationBuilder));
        },
        splashColor: action.color.withAlpha(90),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: action.color, width: 2),
                  color: action.color.withAlpha(30),
                ),
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white,
                  child: Icon(action.icon, color: action.color, size: 28),
                ),
              ),
              const Spacer(),
              Text(
                action.title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: action.color,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                action.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black87,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardAction {
  const _DashboardAction({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.destinationBuilder,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final WidgetBuilder destinationBuilder;
}
