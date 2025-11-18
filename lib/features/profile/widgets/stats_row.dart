import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  final int total;
  final int active;
  final int completed;
  final bool isWeb;

  const StatsRow({
    super.key,
    required this.total,
    required this.active,
    required this.completed,
    this.isWeb = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(isWeb ? 24 : 20),
      margin: EdgeInsets.symmetric(horizontal: isWeb ? 40 : 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStat(
            context,
            'Total',
            total.toString(),
            Icons.inventory_2_rounded,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.white.withOpacity(0.3),
          ),
          _buildStat(
            context,
            'Active',
            active.toString(),
            Icons.pending_actions_rounded,
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.white.withOpacity(0.3),
          ),
          _buildStat(
            context,
            'Done',
            completed.toString(),
            Icons.check_circle_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildStat(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: isWeb ? 28 : 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: isWeb ? 28 : 24,
              ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.white.withOpacity(0.9),
                fontSize: isWeb ? 14 : 12,
              ),
        ),
      ],
    );
  }
}
