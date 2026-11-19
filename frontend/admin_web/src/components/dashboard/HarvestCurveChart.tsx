import React from 'react';
import { AreaChart, Area, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Legend } from 'recharts';

interface HarvestCurveProps {
  data: {
    month: string;
    hemisferioSur: number;
    hemisferioNorte: number;
  }[];
}

export const HarvestCurveChart: React.FC<HarvestCurveProps> = ({ data }) => {
  return (
    <div className="bg-white rounded-xl border border-slate-200/80 p-5 shadow-xs">
      <div className="mb-4">
        <h4 className="text-base font-bold text-slate-900">Calendario por hemisferio</h4>
        <p className="text-xs text-slate-500">Ventanas abiertas a mitad de mes por hemisferio</p>
      </div>

      <div className="h-72 w-full">
        <ResponsiveContainer width="100%" height="100%">
          <AreaChart data={data} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
            <defs>
              <linearGradient id="colorSur" x1="0" y1="0" x2="0" y2="1">
                <stop offset="5%" stopColor="var(--chart-south, #477457)" stopOpacity={0.4} />
                <stop offset="95%" stopColor="var(--chart-south, #477457)" stopOpacity={0.0} />
              </linearGradient>
              <linearGradient id="colorNorte" x1="0" y1="0" x2="0" y2="1">
                <stop offset="5%" stopColor="var(--chart-north, #aa643d)" stopOpacity={0.4} />
                <stop offset="95%" stopColor="var(--chart-north, #aa643d)" stopOpacity={0.0} />
              </linearGradient>
            </defs>
            <CartesianGrid strokeDasharray="3 3" stroke="var(--chart-grid, #f1f5f9)" />
            <XAxis dataKey="month" tick={{ fontSize: 11, fill: 'var(--chart-label, #64748b)' }} axisLine={{ stroke: 'var(--chart-axis, #cbd5e1)' }} />
            <YAxis tick={{ fontSize: 11, fill: 'var(--chart-label, #64748b)' }} axisLine={{ stroke: 'var(--chart-axis, #cbd5e1)' }} />
            <Tooltip
              contentStyle={{ backgroundColor: '#0f172a', borderColor: '#1e293b', borderRadius: '8px', color: '#fff', fontSize: '12px' }}
              itemStyle={{ color: '#e2e8f0' }}
            />
            <Legend verticalAlign="top" height={36} iconType="circle" wrapperStyle={{ fontSize: '12px' }} />
            <Area
              type="monotone"
              dataKey="hemisferioSur"
              name="Hemisferio Sur (Chile, Perú, Arg, Sudáfrica)"
              stroke="var(--chart-south, #477457)"
              strokeWidth={2.5}
              fillOpacity={1}
              fill="url(#colorSur)"
            />
            <Area
              type="monotone"
              dataKey="hemisferioNorte"
              name="Hemisferio Norte (España, EE.UU., Italia, Turquía)"
              stroke="var(--chart-north, #aa643d)"
              strokeWidth={2.5}
              fillOpacity={1}
              fill="url(#colorNorte)"
            />
          </AreaChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
};

