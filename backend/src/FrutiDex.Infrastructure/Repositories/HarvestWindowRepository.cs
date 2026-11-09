using Microsoft.EntityFrameworkCore;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Enums;
using FrutiDex.Infrastructure.Contexts;

namespace FrutiDex.Infrastructure.Repositories;

public class HarvestWindowRepository : IHarvestWindowRepository
{
    private readonly AppDbContext _context;

    public HarvestWindowRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<HarvestWindow?> GetByIdAsync(int id, CancellationToken cancellationToken = default)
    {
        return await _context.HarvestWindows
            .Include(hw => hw.Variety)
            .FirstOrDefaultAsync(hw => hw.Id == id, cancellationToken);
    }

    public async Task<IReadOnlyList<HarvestWindow>> GetByVarietyIdAsync(int varietyId, CancellationToken cancellationToken = default)
    {
        return await _context.HarvestWindows
            .Where(hw => hw.VarietyId == varietyId)
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<IReadOnlyList<HarvestWindow>> GetActiveWindowsAsync(int weekNumber, Hemisphere hemisphere, CancellationToken cancellationToken = default)
    {
        return await _context.HarvestWindows
            .Include(hw => hw.Variety)
            .Where(hw => hw.Hemisphere == hemisphere && hw.StartWeek <= weekNumber && hw.EndWeek >= weekNumber)
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<HarvestWindow> AddAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default)
    {
        await _context.HarvestWindows.AddAsync(harvestWindow, cancellationToken);
        await _context.SaveChangesAsync(cancellationToken);
        return harvestWindow;
    }

    public async Task UpdateAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default)
    {
        _context.HarvestWindows.Update(harvestWindow);
        await _context.SaveChangesAsync(cancellationToken);
    }

    public async Task DeleteAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default)
    {
        _context.HarvestWindows.Remove(harvestWindow);
        await _context.SaveChangesAsync(cancellationToken);
    }
}

