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
            .InWeek(weekNumber, hemisphere)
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


// Codex (OpenAI) helped handle harvest periods that span December and January.
internal static class HarvestWindowQuery
{
    // Una cosecha puede empezar en diciembre y seguir en enero.
    internal static IQueryable<HarvestWindow> InWeek(this IQueryable<HarvestWindow> windows, int week, Hemisphere hemisphere)
    {
        return windows.Where(w => w.Hemisphere == hemisphere &&
            (w.StartWeek <= w.EndWeek
                ? w.StartWeek <= week && week <= w.EndWeek
                : week >= w.StartWeek || week <= w.EndWeek));
    }
}
