import 'package:flutter/material.dart';

/// Top market overview row (021 Trade style): two indices, divider, chevron.
class MarketIndicesBar extends StatelessWidget {
  const MarketIndicesBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _IndexTile(
              title: 'SENSEX 18TH SEP 8…',
              tag: 'BSE',
              value: '1,225.55',
              change: '+144.50 (13.36%)',
              isPositive: true,
            ),
          ),
          Container(
            width: 1,
            height: 44,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: _IndexTile(
              title: 'NIFTY BANK',
              tag: '',
              value: '54,172.85',
              change: '-14.05 (-0.03%)',
              isPositive: false,
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey.shade600, size: 22),
        ],
      ),
    );
  }
}

class _IndexTile extends StatelessWidget {
  const _IndexTile({
    required this.title,
    required this.tag,
    required this.value,
    required this.change,
    required this.isPositive,
  });

  final String title;
  final String tag;
  final String value;
  final String change;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final changeColor =
        isPositive ? const Color(0xFF4CAF50) : const Color(0xFFF44336);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              if (tag.isNotEmpty) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Text(
            change,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: changeColor,
            ),
          ),
        ],
      ),
    );
  }
}
