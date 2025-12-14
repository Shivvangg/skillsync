import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  final String userName;
  final String availability;
  final ValueChanged<String> onAvailabilityChanged;

  const HeaderSection({
    super.key,
    required this.userName,
    required this.availability,
    required this.onAvailabilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Greeting
        Text(
          _getGreeting(),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        
        // Name
        Text(
          userName,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // Availability Dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: _getAvailabilityColor(availability).withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _getAvailabilityColor(availability).withOpacity(0.5),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: availability.toLowerCase(),
              icon: const Icon(Icons.arrow_drop_down, size: 20),
              isDense: true,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  onAvailabilityChanged(newValue);
                }
              },
              items: <String>['available', 'busy', 'away']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: _getAvailabilityColor(value),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        value[0].toUpperCase() + value.substring(1),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: _getAvailabilityColor(value),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  Color _getAvailabilityColor(String status) {
    switch (status.toLowerCase()) {
      case 'available':
        return Colors.green;
      case 'busy':
        return Colors.orange;
      case 'away':
        return Colors.grey;
      default:
        return Colors.green;
    }
  }
}
