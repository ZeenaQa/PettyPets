import 'package:flutter/material.dart';
import 'package:pettypets/clinic/clinic_profile_screen.dart';
import 'package:pettypets/shared_screens/help_cases_screen.dart';
import 'package:pettypets/shared_screens/lost_list_screen.dart';
import 'package:pettypets/shared_screens/offer_Adoption_screen.dart';
import 'package:pettypets/shared_screens/petty_pets_screen.dart';

import 'package:pettypets/shared_screens/request_adoption_screen.dart';
import 'package:pettypets/widgets/shared_widgets.dart';

class ClinicHomeScreen extends StatelessWidget {
  const ClinicHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      drawer: AppDrawer2(
        onProfileTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const ClinicProfileScreen()));
        },
       
        onAdoptionTap: () {
            Navigator.push(context,
              MaterialPageRoute(builder: (context) => const RequestAdoptionScreen()));
        },
        onOfferAdoptionTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => const OfferAdoptionScreen()));
        },
        onLostTap: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context) => const LostListScreen()));
        },
        onHelpTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const HelpCasesScreen()));
        },
        onPettyPits: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const PettyPetsHomeScreen()));
        },
      ),
        body: Padding(
  padding: const EdgeInsets.all(16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [

      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Image.asset(
          'assets/WhatsApp Image 2025-12-23 at 10.29.16 AM.jpeg', 
          height: 180,
          fit: BoxFit.contain,
        ),
      ),

      const SizedBox(height: 24),

    
      const Text(
        'PettyPets is a mobile application dedicated to helping animals in need. '
        'It connects volunteers, shelters, and adopters in one place to support '
        'animal rescue, adoption, and care in an easy and organized way.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
        ),
      ),
    ],
  ),
),

    );
  }
}
