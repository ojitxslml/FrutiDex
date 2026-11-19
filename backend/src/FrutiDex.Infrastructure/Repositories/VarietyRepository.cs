using Microsoft.EntityFrameworkCore;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Enums;
using FrutiDex.Infrastructure.Contexts;

namespace FrutiDex.Infrastructure.Repositories;

public class VarietyRepository : IVarietyRepository
{
    private readonly AppDbContext _context;

    public VarietyRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<Variety?> GetByIdAsync(int id, CancellationToken cancellationToken = default)
    {
        return await _context.Varieties
            .Include(v => v.Translations)
            .Include(v => v.HarvestWindows)
            .Include(v => v.Species)
            .FirstOrDefaultAsync(v => v.Id == id, cancellationToken);
    }

    public async Task<IReadOnlyList<Variety>> GetAllAsync(CancellationToken cancellationToken = default)
    {
        return await _context.Varieties
            .Include(v => v.Translations)
            .Include(v => v.HarvestWindows)
            .Include(v => v.Species)
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<Variety>> GetBySpeciesIdAsync(int speciesId, CancellationToken cancellationToken = default)
    {
        return await _context.Varieties
            .Where(v => v.SpeciesId == speciesId)
            .Include(v => v.Translations)
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<Variety>> GetByHarvestWeekAsync(int weekNumber, Hemisphere hemisphere, CancellationToken cancellationToken = default)
    {
        return await _context.Varieties
            .Include(v => v.Translations)
            .Include(v => v.HarvestWindows)
            .Where(v => v.HarvestWindows.Any(hw => 
                hw.Hemisphere == hemisphere && 
                hw.StartWeek <= weekNumber && 
                hw.EndWeek >= weekNumber))
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<Variety> AddAsync(Variety variety, CancellationToken cancellationToken = default)
    {
        await _context.Varieties.AddAsync(variety, cancellationToken);
        await _context.SaveChangesAsync(cancellationToken);
        return variety;
    }

    public async Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default)
    {
        var affected = await _context.Varieties
            .Where(item => item.Id == id)
            .ExecuteUpdateAsync(setters => setters
                .SetProperty(item => item.ImageUrl, imageUrl)
                .SetProperty(item => item.UpdatedAt, DateTime.UtcNow), cancellationToken);

        return affected > 0;
    }

    public async Task UpdateAsync(Variety variety, CancellationToken cancellationToken = default)
    {
        _context.Varieties.Update(variety);
        await _context.SaveChangesAsync(cancellationToken);
    }

    public async Task DeleteAsync(Variety variety, CancellationToken cancellationToken = default)
    {
        _context.Varieties.Remove(variety);
        await _context.SaveChangesAsync(cancellationToken);
    }

    public async Task<bool> ExistsAsync(int id, CancellationToken cancellationToken = default)
    {
        return await _context.Varieties
            .AnyAsync(v => v.Id == id, cancellationToken);
    }
}