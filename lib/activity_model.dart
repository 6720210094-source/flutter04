import 'package:flutter/material.dart';

class Activity {
  final String id;
  final String title;
  final String description;
  final String status;
  final String imageAsset;
  final IconData icon;

  const Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.imageAsset,
    required this.icon,
  });
}

const List<Activity> mockActivities = [
  Activity(
    id: '1',
    title: 'Leadership Camp 2025',
    description: 'ค่ายพัฒนาภาวะผู้นำที่ส่งเสริมการทำงานเป็นทีม การสื่อสาร และการตัดสินใจ',
    status: 'Approved',
    imageAsset: 'assets/images/leadership_camp.jpg',
    icon: Icons.groups_rounded,
  ),
  Activity(
    id: '2',
    title: 'AI Workshop',
    description:
        'เวิร์กช็อปเรียนรู้พื้นฐานปัญญาประดิษฐ์และทดลองใช้เครื่องมือ AI',
    status: 'Pending',
    imageAsset: 'assets/images/ai_workshop.jpg',
    icon: Icons.smart_toy_rounded,
  ),
  Activity(
    id: '3',
    title: 'Volunteer Project',
    description: 'โครงการจิตอาสาที่ร่วมมือกันทำกิจกรรมเพื่อช่วยเหลือชุมชน',
    status: 'Rejected',
    imageAsset: 'assets/images/volunteer_project.jpg',
    icon: Icons.volunteer_activism_rounded,
  ),
  Activity(
    id: '4',
    title: 'กิจกรรมปีนผา (Rock Climbing)',
    description:
        'กิจกรรมปีนผาที่ฝึกความแข็งแรง การวางแผน และการดูแลความปลอดภัย',
    status: 'Pending',
    imageAsset: 'assets/images/rock_climbing.jpg',
    icon: Icons.terrain_rounded,
  ),
  Activity(
    id: '5',
    title: 'กิจกรรมทำอาหาร (Cooking Class)',
    description: 'คลาสทำอาหารที่ฝึกการเตรียมวัตถุดิบและลงมือปรุงเมนูร่วมกัน',
    status: 'Approved',
    imageAsset: 'assets/images/cooking_class.jpg',
    icon: Icons.restaurant_rounded,
  ),
];
