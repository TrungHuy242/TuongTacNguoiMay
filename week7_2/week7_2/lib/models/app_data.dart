import 'package:flutter/material.dart';

import '../theme/app_thheme.dart';

class Destination {
  final String name;
  final String location;
  final String priceLabel;
  final double rating;
  final String imageUrl;

  const Destination({
    required this.name,
    required this.location,
    required this.priceLabel,
    required this.rating,
    required this.imageUrl,
  });
}

class ServiceItem {
  final IconData icon;
  final Color accent;
  final String title;
  final String description;
  final bool highlighted;

  const ServiceItem({
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    this.highlighted = false,
  });
}

class FeatureItem {
  final IconData icon;
  final Color accent;
  final String title;
  final String subtitle;

  const FeatureItem({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
  });
}

class PartnerBrand {
  final IconData icon;
  final String name;

  const PartnerBrand({
    required this.icon,
    required this.name,
  });
}

class TravelFact {
  final String value;
  final String label;

  const TravelFact({
    required this.value,
    required this.label,
  });
}

class Testimonial {
  final String name;
  final String role;
  final String quote;
  final String avatarUrl;

  const Testimonial({
    required this.name,
    required this.role,
    required this.quote,
    required this.avatarUrl,
  });
}

class FooterGroup {
  final String title;
  final List<String> items;

  const FooterGroup({
    required this.title,
    required this.items,
  });
}

class AppData {
  static const navItems = <String>[
    'Home',
    'Discover',
    'Special Deals',
    'Contact',
  ];

  static const partners = <PartnerBrand>[
    PartnerBrand(icon: Icons.explore_rounded, name: 'tripadvisor'),
    PartnerBrand(icon: Icons.local_activity_outlined, name: 'expedia'),
    PartnerBrand(icon: Icons.luggage_rounded, name: 'Booking.com'),
    PartnerBrand(icon: Icons.home_work_outlined, name: 'Airbnb'),
  ];

  static const services = <ServiceItem>[
    ServiceItem(
      icon: Icons.map_outlined,
      accent: AppColors.orange,
      title: 'Best Tour Guide',
      description: 'Expert local guides for every destination.',
    ),
    ServiceItem(
      icon: Icons.calendar_month_rounded,
      accent: AppColors.yellow,
      title: 'Easy Booking',
      description: 'Fast reservations with flexible schedules.',
      highlighted: true,
    ),
    ServiceItem(
      icon: Icons.confirmation_number_outlined,
      accent: AppColors.pink,
      title: 'Low Booking Cost',
      description: 'Great value packages without hidden fees.',
    ),
  ];

  static const destinations = <Destination>[
    Destination(
      name: 'Paradise Beach, Bantayan Island',
      location: 'Rome, Italy',
      priceLabel: '\$550.16',
      rating: 4.8,
      imageUrl: 'assets/images/destination_1.png',
    ),
    Destination(
      name: 'Ocean with full of Colors',
      location: 'Maldives',
      priceLabel: '\$20.99',
      rating: 4.5,
      imageUrl: 'assets/images/destination_2.png',
    ),
    Destination(
      name: 'Mountain View, Above the Cloud',
      location: 'United Arab Emirates',
      priceLabel: '\$150.99',
      rating: 5.0,
      imageUrl: 'assets/images/destination_3.png',
    ),
  ];

  static const travelFacts = <TravelFact>[
    TravelFact(value: '500+', label: 'Holiday Package'),
    TravelFact(value: '100', label: 'Luxury Hotel'),
    TravelFact(value: '7', label: 'Premium Airlines'),
    TravelFact(value: '2k+', label: 'Happy Customer'),
  ];

  static const features = <FeatureItem>[
    FeatureItem(
      icon: Icons.shield_outlined,
      accent: AppColors.orange,
      title: 'We offer best services',
      subtitle: 'Curated trips with support from planning to arrival.',
    ),
    FeatureItem(
      icon: Icons.schedule_rounded,
      accent: AppColors.yellow,
      title: 'Schedule your trip',
      subtitle: 'Organize routes, dates and stays without the friction.',
    ),
    FeatureItem(
      icon: Icons.discount_outlined,
      accent: AppColors.pink,
      title: 'Get discounted coupons',
      subtitle: 'Unlock price drops and member-only offers instantly.',
    ),
  ];

  static const testimonials = <Testimonial>[
    Testimonial(
      name: 'Mark Smith',
      role: 'Travel Enthusiast',
      quote:
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC.',
      avatarUrl: 'assets/images/testimonial_avatar.png',
    ),
    Testimonial(
      name: 'Sarah Johnson',
      role: 'Adventure Seeker',
      quote:
          'The trip planning felt effortless. Every stay, transfer and activity was polished and well timed.',
      avatarUrl: 'assets/images/testimonial_avatar.png',
    ),
    Testimonial(
      name: 'David Lee',
      role: 'Remote Explorer',
      quote:
          'The interface is clean, booking is quick, and the destination curation feels premium without being complicated.',
      avatarUrl: 'assets/images/testimonial_avatar.png',
    ),
  ];

  static const footerGroups = <FooterGroup>[
    FooterGroup(
      title: 'Company',
      items: ['About', 'Career', 'Mobile'],
    ),
    FooterGroup(
      title: 'Contact',
      items: ['Why Travlog?', 'Partner with us', 'FAQ\'s', 'Blog'],
    ),
    FooterGroup(
      title: 'Meet Us',
      items: ['+00 92 1234 56789', 'info@travlog.com', '205. R Street, New York'],
    ),
  ];

  static const heroLargeImage = 'assets/images/hero_card_1.png';
  static const heroTopImage = 'assets/images/hero_card_2.png';
  static const heroBottomImage = 'assets/images/hero_card_3.png';
  static const travelPointImage = 'assets/images/travel_point.png';
  static const featureCollageImage = 'assets/images/feature_collage.png';
}
