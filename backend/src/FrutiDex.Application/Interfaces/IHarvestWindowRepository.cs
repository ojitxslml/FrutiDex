using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Interfaces;

public interface IHarvestWindowRepository
{
    Task<HarvestWindow?> GetByIdAsync(int id, CancellationToken cancellationToken = default);

    Task<IReadOnlyList<HarvestWindow>> GetByVarietyIdAsync(int varietyId, CancellationToken cancellationToken = default);

    Task<IReadOnlyList<HarvestWindow>> GetActiveWindowsAsync(int weekNumber, Hemisphere hemisphere, CancellationToken cancellationToken = default);

    Task<HarvestWindow> AddAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
    Task UpdateAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
    Task DeleteAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
}
