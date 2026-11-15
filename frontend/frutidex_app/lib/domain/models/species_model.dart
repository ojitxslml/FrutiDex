import 'package:equatable/equatable.dart';

class SpeciesModel extends Equatable {
  final int id;
  final String commonName;
  final String? scientificName;
  final String? description;
  final String? iconName;
  final String? imageUrl;
  final int varietiesCount;

  const SpeciesModel({
    required this.id,
    required this.commonName,
    this.scientificName,
    this.description,
    this.iconName,
    this.imageUrl,
    this.varietiesCount = 0,
  });

  @override
  List<Object?> get props => [
        id,
        commonName,
        scientificName,
        description,
        iconName,
        imageUrl,
        varietiesCount,
      ];
}

