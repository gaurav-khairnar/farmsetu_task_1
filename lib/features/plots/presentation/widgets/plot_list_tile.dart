import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';

Color _colorFromHex(String hex) {
  var value = hex.replaceAll('#', '');
  if (value.length == 6) value = 'FF$value';
  return Color(int.parse(value, radix: 16));
}

class PlotListTile extends StatelessWidget {
  final Plot plot;
  final VoidCallback onTap;

  const PlotListTile({super.key, required this.plot, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final primaryCrop = plot.crops.isNotEmpty ? plot.crops.first : null;
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: primaryCrop != null
              ? _colorFromHex(primaryCrop.colorHex)
              : Colors.grey,
          child: const Icon(Icons.grass, color: Colors.white, size: 20),
        ),
        title: Text(
          plot.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${primaryCrop?.name ?? 'No crop'} · ${plot.area.toStringAsFixed(2)} ${plot.areaUnit}',
        ),
        trailing: Text(plot.farmName, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}
