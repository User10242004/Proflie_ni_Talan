import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Skills",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              // ✅ Swapped colors
              color: isDark
                  ? const Color.fromARGB(255, 255, 254, 254) // Black in dark mode
                  : const Color.fromARGB(255, 3, 3, 3), // White in light mode
            ),
          ),
          const SizedBox(height: 12),

          Center(
            child: Container(
              width: 400,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                // ✅ Swapped container background
                color: isDark
                    ? const Color(0xFFF5F3FA) // Light color in dark mode
                    : const Color(0xFF1A1A1A), // Dark color in light mode
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark
                      ? Colors.deepPurpleAccent.withOpacity(0.1)
                      : Colors.cyanAccent.withOpacity(0.1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.deepPurple.withOpacity(0.08)
                        : Colors.cyanAccent.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSkillCategory(context, 'Designs', [
                    [
                      'JavaScript',
                      Icons.javascript,
                      const Color.fromARGB(255, 111, 239, 26),
                    ],
                  ]),
                  const SizedBox(height: 14),

                  _buildSkillCategory(context, 'Programming Languages', [
                    [
                      'Python',
                      Icons.timeline,
                      const Color.fromARGB(255, 125, 143, 222),
                    ],
                  ]),
                  const SizedBox(height: 14),

                  _buildSkillCategory(context, 'Hobbies', [
                    [
                      'Fishkeeping',
                      Icons.set_meal,
                      const Color.fromARGB(255, 0, 191, 255),
                    ],
                  ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(
    BuildContext context,
    String title,
    List<List<dynamic>> items,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: TextAlign.left,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            // ✅ Swapped text colors
            color: isDark
                ? const Color.fromARGB(255, 48, 48, 168)
                : const Color.fromARGB(255, 205, 93, 188),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items
              .map(
                (item) =>
                    _buildSkillCard(item[0], item[1], item[2], isDark),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSkillCard(
    String title,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      width: 130,
      decoration: BoxDecoration(
        // ✅ Swapped card color
        color: isDark ? Colors.white : Colors.grey.shade900,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.4), width: 1),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 3,
            offset: const Offset(0, 1.5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                // ✅ Swapped text color
                color: isDark ? Colors.black87 : Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
