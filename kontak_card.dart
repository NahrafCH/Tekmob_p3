import 'package:flutter/material.dart';

class KontakCard extends StatelessWidget {
  final String nama;
  final String deskripsi;
  final String icon;
  final Color color;

  const KontakCard({
    super.key,
    required this.nama,
    required this.deskripsi,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.4), width: 2),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(width: 16),

          // Content - Expanded + Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(nama, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.grey[900])),
                const SizedBox(height: 4),
                Text(deskripsi, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              ],
            ),
          ),

          const Spacer(),

          // Phone Action
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.green[50], shape: BoxShape.circle),
            child: Icon(Icons.phone, color: Colors.green[700], size: 20),
          ),
        ],
      ),
    );
  }
}