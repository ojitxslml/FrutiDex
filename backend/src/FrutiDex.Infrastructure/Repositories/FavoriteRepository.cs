using Microsoft.EntityFrameworkCore;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;
using FrutiDex.Infrastructure.Contexts;

namespace FrutiDex.Infrastructure.Repositories;

public class FavoriteRepository : IFavoriteRepository
{
    private readonly AppDbContext _context;

    public FavoriteRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<Favorite>> GetByUserIdAsync(int userId, CancellationToken cancellationToken = default)
    {
        return await _context.Favorites
            .Include(f => f.Variety)
                .ThenInclude(v => v.Translations)
            .Include(f => f.Variety)
                .ThenInclude(v => v.Species)
                    .ThenInclude(s => s.Translations)
            .Where(f => f.UserId == userId)
            .AsNoTracking()
            .ToListAsync(cancellationToken);
    }

    public async Task<Favorite> AddAsync(Favorite favorite, CancellationToken cancellationToken = default)
    {
        await _context.Favorites.AddAsync(favorite, cancellationToken);
        await _context.SaveChangesAsync(cancellationToken);
        return favorite;
    }

    public async Task DeleteAsync(int userId, int varietyId, CancellationToken cancellationToken = default)
    {
        var favorite = await _context.Favorites
            .FirstOrDefaultAsync(f => f.UserId == userId && f.VarietyId == varietyId, cancellationToken);

        if (favorite != null)
        {
            _context.Favorites.Remove(favorite);
            await _context.SaveChangesAsync(cancellationToken);
        }
    }

    public async Task<bool> IsFavoriteAsync(int userId, int varietyId, CancellationToken cancellationToken = default)
    {
        return await _context.Favorites
            .AnyAsync(f => f.UserId == userId && f.VarietyId == varietyId, cancellationToken);
    }
}

