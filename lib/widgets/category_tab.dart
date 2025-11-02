import 'package:flutter/material.dart';

class CategoryTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryTab({
    super.key, 
    required this.label, 
    required this.isSelected, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final selectedColor = Colors.white;
    final unselectedColor = Colors.white.withValues(alpha: 0.7);
    final textStyle = Theme.of(context).textTheme.bodyLarge;
    
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Teks Kategori
            Text(
              label, 
              textAlign: TextAlign.center,
              style: textStyle?.copyWith(
                color: isSelected ? selectedColor : unselectedColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4), // Spasi antara Teks dan Garis Bawah
            // Underline animated
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              height: 3,

              width: isSelected 
                  ? (label.length * 8.0) 
                  : 0,
              decoration: BoxDecoration(
                color: isSelected ? selectedColor : Colors.transparent, 
                borderRadius: BorderRadius.circular(1.5)
              ),
            ),
          ],
        ),
      ),
    );
  }
}
