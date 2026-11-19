import type { HarvestWindow } from '../types';

// Codex (OpenAI) helped standardize how harvest weeks are calculated.
export function catalogWeek(now = new Date()) {
  const start = new Date(now.getFullYear(), 0, 1);
  const day = (Date.UTC(now.getFullYear(), now.getMonth(), now.getDate()) - Date.UTC(now.getFullYear(), 0, 1)) / 86400000;
  return Math.min(52, Math.ceil((day + start.getDay() + 1) / 7));
}

// Algunas cosechas comienzan en diciembre y terminan al año siguiente.
export function includesWeek({ startWeek, endWeek }: HarvestWindow, week: number) {
  return startWeek <= endWeek ? week >= startWeek && week <= endWeek : week >= startWeek || week <= endWeek;
}
