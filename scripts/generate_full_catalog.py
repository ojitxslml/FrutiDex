import json
from pathlib import Path
from enrichment_data import ADDITIONAL_HARVEST_WINDOWS

root = Path(__file__).resolve().parents[1]
source = root / "data/global_varieties_catalog.json"
catalog = json.loads(source.read_text(encoding="utf-8"))

# Conserva las fechas editadas y añade los países que aún faltan.
# Codex (OpenAI) helped add countries while preserving edited harvest dates.
for species in catalog["species"]:
    name = species["translations"]["es"]["commonName"]
    for variety in species["varieties"]:
        windows = variety["harvestWindows"]
        countries = {window["country"] for window in windows}
        for window in ADDITIONAL_HARVEST_WINDOWS.get((name, variety["name"]), []):
            if window["country"] not in countries:
                windows.append(window)
                countries.add(window["country"])

content = json.dumps(catalog, ensure_ascii=False, indent=2)
source.write_text(content + "\n", encoding="utf-8")
mobile = root / "frontend/frutidex_app/lib/data/database/catalog_seed_data.dart"
mobile.write_text("// Copia inicial del catálogo para consultar sin conexión.\n"
                  + "const String globalCatalogJsonRaw = r'''" + content + "''';\n", encoding="utf-8")
print(f"Catálogo preparado con {len(catalog['species'])} especies.")

