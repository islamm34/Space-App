import 'package:flutter/material.dart';

class Planet {
  final String id;
  final String name;
  final String description;
  final String image;
  final String model3d;
  final String type;
  final double distanceFromSun;
  final double gravity;
  final double temperature;
  final double orbitalPeriod;
  final double rotationPeriod;
  final int numberOfMoons;
  final int diameter;
  final List<String> facts;
  final MaterialColor color;

  Planet({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.model3d,
    required this.type,
    required this.distanceFromSun,
    required this.gravity,
    required this.temperature,
    required this.orbitalPeriod,
    required this.rotationPeriod,
    required this.numberOfMoons,
    required this.diameter,
    required this.facts,
    required this.color,
  });
}