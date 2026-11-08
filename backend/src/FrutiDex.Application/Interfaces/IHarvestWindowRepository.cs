using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Interfaces;

public interface IHarvestWindowRepository
{
    // Obtener una ventana específica
    Task<HarvestWindow?> GetByIdAsync(int id, CancellationToken cancellationToken = default);

    // Obtener todas las ventanas de una variedad (ej. ventana hemisferio sur y norte)
    Task<IReadOnlyList<HarvestWindow>> GetByVarietyIdAsync(int varietyId, CancellationToken cancellationToken = default);

    // Consultar qué ventanas están activas en una semana del año y hemisferio
    Task<IReadOnlyList<HarvestWindow>> GetActiveWindowsAsync(int weekNumber, Hemisphere hemisphere, CancellationToken cancellationToken = default);

    // Operaciones CRUD de administración
    Task<HarvestWindow> AddAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
    Task UpdateAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
    Task DeleteAsync(HarvestWindow harvestWindow, CancellationToken cancellationToken = default);
}