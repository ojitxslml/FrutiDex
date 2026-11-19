using Microsoft.EntityFrameworkCore;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;
using FrutiDex.Infrastructure.Contexts;

namespace FrutiDex.Infrastructure.Repositories;

public class SpeciesRepository : ISpeciesRepository
{
    private readonly AppDbContext _context;

    public SpeciesRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<Species?> GetByIdAsync(int id, CancellationToken cancellationToken = default)
    {
        return await _context.Species
            .Include(s => s.Translations)
            .Include(s => s.Varieties)
            .FirstOrDefaultAsync(s => s.Id == id, cancellationToken);
    }

    public async Task<IReadOnlyList<Species>> GetAllAsync(CancellationToken cancellationToken = default)
    {
        return await _context.Species
            .Include(s => s.Translations)
            .AsNoTracking() // Optimización: Solo lectura, más rápido y consume menos memoria
            .ToListAsync(cancellationToken);
    }

    public async Task<Species> AddAsync(Species species, CancellationToken cancellationToken = default)
    {
        await _context.Species.AddAsync(species, cancellationToken);
        await _context.SaveChangesAsync(cancellationToken);
        return species;
    }

    public async Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default)
    {
        var affected = await _context.Species
            .Where(item => item.Id == id)
            .ExecuteUpdateAsync(setters => setters
                .SetProperty(item => item.ImageUrl, imageUrl)
                .SetProperty(item => item.UpdatedAt, DateTime.UtcNow), cancellationToken);

        return affected > 0;
    }

    public async Task UpdateAsync(Species species, CancellationToken cancellationToken = default)
    {
        _context.Species.Update(species);
        await _context.SaveChangesAsync(cancellationToken);
    }

    public async Task DeleteAsync(Species species, CancellationToken cancellationToken = default)
    {
        _context.Species.Remove(species);
        await _context.SaveChangesAsync(cancellationToken);
    }

    public async Task<bool> ExistsAsync(int id, CancellationToken cancellationToken = default)
    {
        return await _context.Species
            .AnyAsync(s => s.Id == id, cancellationToken);
    }
}