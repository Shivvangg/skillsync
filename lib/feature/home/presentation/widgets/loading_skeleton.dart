import 'package:flutter/material.dart';

class HomeLoadingSkeleton extends StatelessWidget {
  const HomeLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Header Skeleton
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSkeleton(width: 120, height: 16),
            const SizedBox(height: 8),
            _buildSkeleton(width: 160, height: 24),
            const SizedBox(height: 16),
            _buildSkeleton(width: 120, height: 36),
          ],
        ),
        const SizedBox(height: 24),
        
        // Action Cards Skeleton
        Row(
          children: [
            Expanded(child: _buildActionCardSkeleton()),
            const SizedBox(width: 16),
            Expanded(child: _buildActionCardSkeleton()),
          ],
        ),
        const SizedBox(height: 24),
        
        // Pending Actions Skeleton
        _buildSkeleton(height: 80, radius: 12),
        const SizedBox(height: 24),
        
        // Projects Section Skeleton
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeaderSkeleton(),
            const SizedBox(height: 12),
            _buildProjectSkeleton(),
            const SizedBox(height: 8),
            _buildProjectSkeleton(),
          ],
        ),
        const SizedBox(height: 24),
        
        // Tasks Section Skeleton
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeaderSkeleton(),
            const SizedBox(height: 12),
            _buildTaskSkeleton(),
            const SizedBox(height: 8),
            _buildTaskSkeleton(),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionHeaderSkeleton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSkeleton(width: 120, height: 20),
        _buildSkeleton(width: 60, height: 16),
      ],
    );
  }

  Widget _buildActionCardSkeleton() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSkeleton(width: 40, height: 40, radius: 20),
            const SizedBox(height: 12),
            _buildSkeleton(width: 100, height: 16),
            const SizedBox(height: 4),
            _buildSkeleton(width: 80, height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectSkeleton() {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: _buildSkeleton(width: 40, height: 40, radius: 8),
        title: _buildSkeleton(width: 120, height: 16),
        subtitle: _buildSkeleton(width: 80, height: 12),
        trailing: _buildSkeleton(width: 60, height: 24, radius: 12),
      ),
    );
  }

  Widget _buildTaskSkeleton() {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: _buildSkeleton(width: 8, height: 8, radius: 4),
        title: _buildSkeleton(width: 150, height: 16),
        trailing: _buildSkeleton(width: 24, height: 24, radius: 4),
      ),
    );
  }

  Widget _buildSkeleton({
    double? width,
    double? height,
    double radius = 4,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(radius),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4),
    );
  }
}
