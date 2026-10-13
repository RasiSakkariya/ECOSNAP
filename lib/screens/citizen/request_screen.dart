import 'package:eco_snap/core/app_theme.dart';
import 'package:eco_snap/core/theme.dart';
import 'package:flutter/material.dart';

import '../common/history_screen.dart'; // Will create this common widget
import 'donation_form_screen.dart';
import 'waste_form_screen.dart';

class CitizenRequestScreen extends StatelessWidget {
  const CitizenRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor:AppTColors.primaryGreen,
          title: Text('Requests',style: TextStyle(color: Colors.white),),
          bottom:  TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white,
            indicatorColor: Colors.white,
            
            tabs: [
              Tab(text: 'Waste'),
              Tab(text: 'Donation'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body:TabBarView(
          children: [
            WasteFormScreen(),
            DonationFormScreen(),
            HistoryScreen(isCitizen: true), // Placeholder
          ],
        ),
      ),
    );
  }
}
