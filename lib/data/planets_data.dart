import 'package:flutter/material.dart';
import '../models/planet.dart';
final List<Planet> planets = [

  Planet(
    id: '1',
    name: 'Earth',
    description: "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
    image: 'assets/images/earth.png',
    model3d: 'assets/models/earth.glb',
    type: 'Terrestrial',
    distanceFromSun: 1.0,
    gravity: 9.8,
    temperature: 15,
    orbitalPeriod: 365.25,
    rotationPeriod: 24,
    numberOfMoons: 1,
    diameter: 12742,
    color: Colors.blue,
    facts: [
      'Earth is the only known planet with life',
      'Has one natural satellite: the Moon',
    ],
  ),

  Planet(
    id: '2',
    name: 'Mars',
    description: 'Mars is known as the Red Planet due to its reddish appearance.',
    image: 'assets/images/mars.png',
    model3d: 'assets/models/mars.glb',
    type: 'Terrestrial',
    distanceFromSun: 1.52,
    gravity: 3.71,
    temperature: -65,
    orbitalPeriod: 687,
    rotationPeriod: 24.6,
    numberOfMoons: 2,
    diameter: 6779,
    color: Colors.red,
    facts: [
      'Home to the largest volcano in the solar system: Olympus Mons',
      'Has the longest canyon: Values Marineris',
    ],
  ),

  Planet(
    id: '3',
    name: 'Jupiter',
    description: 'Jupiter is the largest planet in the solar system.',
    image: 'assets/images/jupiter.png',
    model3d: 'assets/models/jupiter.glb',
    type: 'Gas Giant',
    distanceFromSun: 5.2,
    gravity: 24.79,
    temperature: -110,
    orbitalPeriod: 4333,
    rotationPeriod: 9.9,
    numberOfMoons: 95,
    diameter: 139820,
    color: Colors.orange,
    facts: [
      'Has the strongest magnetic field of any planet',
      'The Great Red Spot is a giant storm that has lasted for centuries',
    ],
  ),
];