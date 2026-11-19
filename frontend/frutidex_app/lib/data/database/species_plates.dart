// Identifica las láminas que ya están instaladas en el teléfono.
// The atlas illustrations were generated with OpenAI image generation.
const speciesPlateUrls = <String, String>{
  'cherry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_7e56835f_atlas-cherry.webp',
  'apple': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_029df543_atlas-apple.webp',
  'grape': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_5eb54b3c_atlas-grape.webp',
  'blueberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_1b08d1f2_atlas-blueberry.webp',
  'avocado': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032742_c2e2d47d_atlas-avocado.webp',
  'peach': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_1c514d08_atlas-peach.webp',
  'pear': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_bcc93a83_atlas-pear.webp',
  'plum': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_88307e24_atlas-plum.webp',
  'apricot': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_14575820_atlas-apricot.webp',
  'orange': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_88caa3e4_atlas-orange.webp',
  'lemon': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_f7ec8411_atlas-lemon.webp',
  'mandarin': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_c15fb8f2_atlas-mandarin.webp',
  'mango': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_7f6e21fa_atlas-mango.webp',
  'strawberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_a3f708f2_atlas-strawberry.webp',
  'banana': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_bbc01002_atlas-banana.webp',
  'pineapple': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_53151277_atlas-pineapple.webp',
  'fig': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_029f35f1_atlas-fig.webp',
  'olive': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_2fde590a_atlas-olive.webp',
  'almond': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_421760cc_atlas-almond.webp',
  'grapefruit': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_221bec69_atlas-grapefruit.webp',
  'kiwi': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_c2aedd50_atlas-kiwi.webp',
  'raspberry': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_7ee13f4c_atlas-raspberry.webp',
  'pomegranate': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_9da7f837_atlas-pomegranate.webp',
  'walnut': 'https://frutidexstorage.blob.core.windows.net/fd-species/20261119032743_aff75d81_atlas-walnut.webp',
};

const _scientificNames = <String, String>{
  'cherry': 'Prunus avium',
  'apple': 'Malus domestica',
  'grape': 'Vitis vinifera',
  'blueberry': 'Vaccinium corymbosum',
  'avocado': 'Persea americana',
  'peach': 'Prunus persica',
  'pear': 'Pyrus communis',
  'plum': 'Prunus domestica',
  'apricot': 'Prunus armeniaca',
  'orange': 'Citrus sinensis',
  'lemon': 'Citrus limon',
  'mandarin': 'Citrus reticulata',
  'mango': 'Mangifera indica',
  'strawberry': 'Fragaria x ananassa',
  'banana': 'Musa paradisiaca',
  'pineapple': 'Ananas comosus',
  'fig': 'Ficus carica',
  'olive': 'Olea europaea',
  'almond': 'Prunus dulcis',
  'grapefruit': 'Citrus paradisi',
  'kiwi': 'Actinidia deliciosa',
  'raspberry': 'Rubus idaeus',
  'pomegranate': 'Punica granatum',
  'walnut': 'Juglans regia',
};

// Reconoce la especie aunque una ficha nueva use el mismo icono.
String? speciesPlateAsset(String? icon, String? scientificName) {
  final name = _scientificNames[icon];
  if (name == null || name.toLowerCase() != scientificName?.trim().toLowerCase()) {
    return null;
  }
  return 'assets/species/$icon.webp';
}
