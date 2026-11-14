import json

with open('data/global_varieties_catalog.json', encoding='utf-8') as f:
    catalog = json.load(f)

print(f"Total species: {len(catalog['species'])}")
total_varieties = sum(len(s['varieties']) for s in catalog['species'])
print(f"Total varieties: {total_varieties}")

country_variety_counts = {}
for s in catalog['species']:
    for v in s['varieties']:
        countries = set(hw['country'] for hw in v.get('harvestWindows', []))
        for c in countries:
            country_variety_counts[c] = country_variety_counts.get(c, 0) + 1

print("\nVarieties per country:")
for c, count in sorted(country_variety_counts.items(), key=lambda x: -x[1]):
    print(f"  {c}: {count} varieties")

key_countries = ['Chile', 'Perú', 'España', 'Estados Unidos', 'México', 'Argentina']
for kc in key_countries:
    species_present = set()
    for s in catalog['species']:
        for v in s['varieties']:
            for hw in v.get('harvestWindows', []):
                if hw['country'] == kc:
                    species_present.add(s['translations']['es']['commonName'])
    all_species = set(s['translations']['es']['commonName'] for s in catalog['species'])
    missing = all_species - species_present
    print(f"\n{kc}: {len(species_present)}/{len(all_species)} species with harvest windows.")
    print(f"  Missing: {sorted(missing)}")

