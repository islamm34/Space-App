import 'package:flutter/material.dart';
import '../models/planet.dart';
import '../data/planets_data.dart';
import '../style/app_assets.dart';

class ExploreMars extends StatelessWidget {
  const ExploreMars({super.key});

  Planet getMars() {
    return planets.firstWhere((planet) => planet.id == '2');
  }

  @override
  Widget build(BuildContext context) {
    final mars = getMars();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  AppAssets.Rectangle4,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  height: 150,
                ),
                Positioned(
                  top: 40,
                  left: 15,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      'Mars',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 10,right: 100,left: 0),
              child: Text(
                'Mars: The Red Planet',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      blurRadius: 10,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 400,
              margin: EdgeInsets.symmetric(vertical: 20),
              child: Image.asset(
                AppAssets.earth1Variant  ,
                height: 370,
                fit: BoxFit.contain,
              ),
            ),
            Text(
              mars.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    mars.description,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Scientific Information',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildInfoRow('Distance from Sun (AU):', mars.distanceFromSun.toStringAsFixed(2)),
                  _buildInfoRow('Length of Day (hours):', mars.rotationPeriod.toString()),
                  _buildInfoRow('Orbital Period (days):', mars.orbitalPeriod.toString()),
                  _buildInfoRow('Diameter (km):', _formatNumber(mars.diameter)),
                  _buildInfoRow('Gravity (m/s²):', mars.gravity.toString()),
                  _buildInfoRow('Temperature (°C):', mars.temperature.toString()),
                  _buildInfoRow('Number of Moons:', mars.numberOfMoons.toString()),
                ],
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
  }
  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: title,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(
                  text: ' $value',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Divider(
            color: Colors.grey[800],
            height: 1,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}