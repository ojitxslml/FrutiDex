using FrutiDex.Domain.Entities;

namespace FrutiDex.Application.Interfaces;

public interface ISpeciesRepository
{
    // Obtener una especie por ID (opcionalmente con sus traducciones cargadas)
    Task<Species?> GetByIdAsync(int id, CancellationToken cancellationToken = default);

    // Obtener todas las especies (para la pantalla principal del catálogo)
    Task<IReadOnlyList<Species>> GetAllAsync(CancellationToken cancellationToken = default);

    // Operaciones de administración (crear, editar, eliminar)
    Task<Species> AddAsync(Species species, CancellationToken cancellationToken = default);
    Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default);
    Task UpdateAsync(Species species, CancellationToken cancellationToken = default);
    Task DeleteAsync(Species species, CancellationToken cancellationToken = default);

    // Verificación rápida de existencia
    Task<bool> ExistsAsync(int id, CancellationToken cancellationToken = default);
}