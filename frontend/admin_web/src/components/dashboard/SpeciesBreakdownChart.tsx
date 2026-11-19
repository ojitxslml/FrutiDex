import React from 'react';
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts';

interface SpeciesBreakdownProps {
  data: {
    name: string;
    varieties: number;
  }[];
}

export const SpeciesBreakdownChart: React.FC<SpeciesBreakdownProps> = ({ data }) => {
  return (
    <div className="bg-white rounded-xl border border-slate-200/80 p-5 shadow-xs">
      <div className="mb-4">
        <h4 className="text-base font-bold text-slate-900">Variedades por especie</h4>
        <p className="text-xs text-slate-500">Ocho especies con más variedades</p>
      </div>

      <div className="h-72 w-full">
        <ResponsiveContainer width="100%" height="100%">
          <BarChart data={data} margin={{ top: 10, right: 10, left: -20, bottom: 25 }}>
            <CartesianGrid strokeDasharray="3 3" stroke="var(--chart-grid, #f1f5f9)" />
            <XAxis 
              dataKey="name" 
              tick={{ fontSize: 10, fill: 'var(--chart-label, #64748b)' }}
              angle={-35} 
              textAnchor="end"
              interval={0}
            />
            <YAxis tick={{ fontSize: 11, fill: 'var(--chart-label, #64748b)' }} allowDecimals={false} />
            <Tooltip
              contentStyle={{ backgroundColor: '#0f172a', borderColor: '#1e293b', borderRadius: '8px', color: '#fff', fontSize: '12px' }}
              cursor={{ fill: 'var(--chart-hover, #f8fafc)' }}
            />
            <Bar dataKey="varieties" name="Variedades" fill="var(--chart-south, #059669)" radius={[4, 4, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>
    </div>
  );
};

