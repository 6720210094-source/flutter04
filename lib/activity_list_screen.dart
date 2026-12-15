import 'package:flutter/material.dart';

import 'activity_detail_screen.dart';
import 'activity_image.dart';
import 'activity_model.dart';

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('กิจกรรมที่ลงทะเบียน')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: mockActivities.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 12, indent: 88),
        itemBuilder: (context, index) {
          final activity = mockActivities[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            tileColor: Theme.of(context).colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            leading: SizedBox(
              width: 72,
              height: 72,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ActivityImage(
                  imageAsset: activity.imageAsset,
                  height: 72,
                ),
              ),
            ),
            title: Row(
              children: [
                Icon(
                  activity.icon,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    activity.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    activity.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  _ActivityStatus(status: activity.status),
                ],
              ),
            ),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ActivityDetailScreen(activity: activity),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ActivityStatus extends StatelessWidget {
  final String status;

  const _ActivityStatus({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Approved' => Colors.green.shade800,
      'Pending' => Colors.orange.shade900,
      'Rejected' => Colors.red.shade800,
      _ => Colors.grey,
    };

    return Row(
      children: [
        Icon(Icons.circle, size: 10, color: color),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            'สถานะ: $status',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color),
          ),
        ),
      ],
    );
  }
}
