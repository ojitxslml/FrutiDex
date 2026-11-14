import json

with open('data/global_varieties_catalog.json', encoding='utf-8') as f:
    catalog = json.load(f)

countries = ['Chile', 'Perú', 'España', 'Estados Unidos', 'México', 'Argentina']

def is_in_week(start, end, week):
    if start <= end:
        return start <= week <= end
    else:
        return week >= start or week <= end

print("=== WEEK BY WEEK VARIETY COUNTS ===")
for c in countries:
    empty_weeks = []
    week_counts = {}
    for w in range(1, 53):
        active = []
        for s in catalog['species']:
            for v in s['varieties']:
                for hw in v.get('harvestWindows', []):
                    if hw['country'] == c:
                        if is_in_week(hw['startWeek'], hw['endWeek'], w):
                            active.append((s['translations']['es']['commonName'], v['name']))
        week_counts[w] = len(active)
        if len(active) == 0:
            empty_weeks.append(w)
    
    min_w = min(week_counts.items(), key=lambda x: x[1])
    max_w = max(week_counts.items(), key=lambda x: x[1])
    avg_count = sum(week_counts.values()) / 52.0
    print(f"\n{c}:")
    print(f"  Empty weeks ({len(empty_weeks)}): {empty_weeks}")
    print(f"  Min week: Week {min_w[0]} ({min_w[1]} varieties)")
    print(f"  Max week: Week {max_w[0]} ({max_w[1]} varieties)")
    print(f"  Average active varieties per week: {avg_count:.1f}")


