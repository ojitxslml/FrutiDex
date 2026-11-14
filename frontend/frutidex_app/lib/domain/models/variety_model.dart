import 'package:equatable/equatable.dart';
import 'harvest_window_model.dart';

class VarietyModel extends Equatable {
  final int id;
  final int speciesId;
  final String name;
  final String? breederOrigin;
  final double? brixMin;
  final double? brixMax;
  final double? acidityLevel;
  final String? caliberStandard;
  final String? hexColorSample;
  final String? imageUrl;
  final String? description;
  final String? skinColorDescription;
  final List<HarvestWindowModel> harvestWindows;
  final bool isFavorite;
  final String? speciesCommonName;
  final String? speciesIconName;

  const VarietyModel({
    required this.id,
    required this.speciesId,
    required this.name,
    this.breederOrigin,
    this.brixMin,
    this.brixMax,
    this.acidityLevel,
    this.caliberStandard,
    this.hexColorSample,
    this.imageUrl,
    this.description,
    this.skinColorDescription,
    this.harvestWindows = const [],
    this.isFavorite = false,
    this.speciesCommonName,
    this.speciesIconName,
  });

  VarietyModel copyWith({
    int? id,
    int? speciesId,
    String? name,
    String? breederOrigin,
    double? brixMin,
    double? brixMax,
    double? acidityLevel,
    String? caliberStandard,
    String? hexColorSample,
    String? imageUrl,
    String? description,
    String? skinColorDescription,
    List<HarvestWindowModel>? harvestWindows,
    bool? isFavorite,
    String? speciesCommonName,
    String? speciesIconName,
  }) {
    return VarietyModel(
      id: id ?? this.id,
      speciesId: speciesId ?? this.speciesId,
      name: name ?? this.name,
      breederOrigin: breederOrigin ?? this.breederOrigin,
      brixMin: brixMin ?? this.brixMin,
      brixMax: brixMax ?? this.brixMax,
      acidityLevel: acidityLevel ?? this.acidityLevel,
      caliberStandard: caliberStandard ?? this.caliberStandard,
      hexColorSample: hexColorSample ?? this.hexColorSample,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      skinColorDescription: skinColorDescription ?? this.skinColorDescription,
      harvestWindows: harvestWindows ?? this.harvestWindows,
      isFavorite: isFavorite ?? this.isFavorite,
      speciesCommonName: speciesCommonName ?? this.speciesCommonName,
      speciesIconName: speciesIconName ?? this.speciesIconName,
    );
  }

  @override
  List<Object?> get props => [
        id,
        speciesId,
        name,
        breederOrigin,
        brixMin,
        brixMax,
        acidityLevel,
        caliberStandard,
        hexColorSample,
        imageUrl,
        description,
        skinColorDescription,
        harvestWindows,
        isFavorite,
        speciesCommonName,
        speciesIconName,
      ];
}

