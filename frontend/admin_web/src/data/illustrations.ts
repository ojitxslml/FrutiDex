// Codex (OpenAI) helped share the mobile catalog illustrations with the web app.
const plates = import.meta.glob<string>('../../../frutidex_app/assets/species/*.webp', {
  eager: true, import: 'default', query: '?url',
});

export function illustration(icon?: string) {
  return plates[`../../../frutidex_app/assets/species/${icon}.webp`];
}
