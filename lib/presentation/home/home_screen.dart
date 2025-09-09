import 'package:elssa_app/widgets/feature_section.dart';
import 'package:elssa_app/widgets/safety_screen.dart';
import 'package:elssa_app/widgets/service_section.dart';
import 'package:elssa_app/widgets/why_choose_us_section.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.grey.shade200,
          elevation: 0,
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: Colors.black87, size: 20),
                  SizedBox(width: 5),
                  Text(
                    "Home ▾",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3),
              Text(
                "Inner Circle, Connaught Place, New Delhi, Del...",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search, color: Colors.black54),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 180,
                  child: Image.asset(
                    "assets/images/banner.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                childAspectRatio: 1,
                crossAxisSpacing: 10,
                mainAxisSpacing: 15,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _gridItem("assets/icons/Renovation.png", "Renovation"),
                  _gridItem("assets/icons/Handyman.png", "Handyman"),
                  _gridItem("assets/icons/Moving.png", "Home shifting"),
                  _gridItem("assets/icons/Gardening.png", "Gardening"),
                  _gridItem("assets/icons/Gardening.png", "Declutter"),
                  _gridItem("assets/icons/surface.png", "Painting"),
                ],
              ),
            ),
            SizedBox(height: 30),
            Column(
              children: [
                ServicesSection(
                  title: "Popular Services",
                  items: [
                    ServiceItem(
                        imagePath: "assets/images/kitchen.png",
                        title: "Kitchen Cleaning"),
                    ServiceItem(
                        imagePath: "assets/images/sofa_cleaning2.png",
                        title: "Sofa Cleaning"),
                    ServiceItem(
                        imagePath: "assets/images/full_house.png",
                        title: "Full Home"),
                  ],
                ),
                ServicesSection(
                  title: "Cleaning Services",
                  items: [
                    ServiceItem(
                        imagePath: "assets/images/kitchen_cleaning2.png",
                        title: "Kitchen Cleaning"),
                    ServiceItem(
                        imagePath: "assets/images/sofa_cleaning2.png",
                        title: "Sofa Cleaning"),
                    ServiceItem(
                        imagePath: "assets/images/full_house2.png",
                        title: "Full Home"),
                  ],
                ),
                FeatureSection(
                  items: [
                    FeatureItem(
                        imagePath: "assets/images/Demand.png",
                        title: "On Demand / Scheduled"),
                    FeatureItem(
                        imagePath: "assets/images/verified.png",
                        title: "Verified Partners"),
                    FeatureItem(
                        imagePath: "assets/images/satisfication.png",
                        title: "Satisfaction Guarantee"),
                    FeatureItem(
                        imagePath: "assets/images/pricing.png",
                        title: "Upfront Pricing"),
                    FeatureItem(
                        imagePath: "assets/images/trained.png",
                        title: "Highly Trained Professionals"),
                  ],
                ),
                SizedBox(height: 10),
                WhyChooseUsSection(
                  items: [
                    WhyChooseUsItem(
                      iconPath: "assets/icons/quality.png",
                      title: "Quality Assurance",
                      subtitle: "Your satisfaction is guaranteed",
                    ),
                    WhyChooseUsItem(
                      iconPath: "assets/icons/fixed_price.png",
                      title: "Fixed Prices",
                      subtitle:
                          "No hidden costs, all the prices are known and fixed before booking",
                    ),
                    WhyChooseUsItem(
                      iconPath: "assets/icons/hassel_free.png",
                      title: "Hassle free",
                      subtitle: "Convenient, time saving and secure",
                    ),
                  ],
                ),
                SafetyMeasuresSection(),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _serviceChip(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }

  Widget _gridItem(String iconPath, String label) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(iconPath, height: 40, width: 40),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
