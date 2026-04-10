import 'package:flutter/material.dart';

import '../widgets/destinations_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/navbar.dart';
import '../widgets/newsletter_footer.dart';
import '../widgets/other_sections.dart';
import '../widgets/services_section.dart';
import '../widgets/stats_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TravlogNavbar(),
      body: const SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeroSection(),
              StatsBar(),
              ServicesSection(),
              DestinationsSection(),
              TravelPointSection(),
              FeaturesSection(),
              TestimonialsSection(),
              NewsletterSection(),
              FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}
