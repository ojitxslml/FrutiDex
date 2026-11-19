using FrutiDex.Application.Common.Mappings;
using FrutiDex.Application.Dtos.Species;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities.Translations;

namespace FrutiDex.Application.Services;

public class SpeciesService : ISpeciesService
{
    private readonly ISpeciesRepository _speciesRepository;

    public SpeciesService(ISpeciesRepository speciesRepository)
    {
        _speciesRepository = speciesRepository;
    }

    public async Task<IReadOnlyList<SpeciesResponseDto>> GetAllSpeciesAsync(string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var speciesList = await _speciesRepository.GetAllAsync(cancellationToken);
        return speciesList.Select(s => s.ToDto(languageCode)).ToList();
    }

    public async Task<SpeciesResponseDto?> GetSpeciesByIdAsync(int id, string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var species = await _speciesRepository.GetByIdAsync(id, cancellationToken);
        return species?.ToDto(languageCode);
    }

    public async Task<SpeciesResponseDto> CreateSpeciesAsync(CreateSpeciesRequestDto request, CancellationToken cancellationToken = default)
    {
        var species = request.ToEntity();
        var created = await _speciesRepository.AddAsync(species, cancellationToken);
        return created.ToDto();
    }

    public async Task<SpeciesResponseDto?> UpdateSpeciesAsync(int id, UpdateSpeciesRequestDto request, CancellationToken cancellationToken = default)
    {
        var existing = await _speciesRepository.GetByIdAsync(id, cancellationToken);
        if (existing == null)
            return null;

        existing.ScientificName = request.ScientificName;
        existing.IconName = request.IconName;
        if (!string.IsNullOrWhiteSpace(request.ImageUrl))
        {
            existing.ImageUrl = request.ImageUrl;
        }
        existing.UpdatedAt = DateTime.UtcNow;

        // Actualizar o insertar traducciones
        foreach (var translationDto in request.Translations)
        {
            var existingTranslation = existing.Translations
                .FirstOrDefault(t => t.LanguageCode.Equals(translationDto.LanguageCode, StringComparison.OrdinalIgnoreCase));

            if (existingTranslation != null)
            {
                existingTranslation.CommonName = translationDto.CommonName;
                existingTranslation.Description = translationDto.Description;
            }
            else
            {
                existing.Translations.Add(new SpeciesTranslation
                {
                    SpeciesId = existing.Id,
                    LanguageCode = translationDto.LanguageCode.ToLower(),
                    CommonName = translationDto.CommonName,
                    Description = translationDto.Description
                });
            }
        }

        await _speciesRepository.UpdateAsync(existing, cancellationToken);
        return existing.ToDto();
    }

    public Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default)
        => _speciesRepository.UpdateImageUrlAsync(id, imageUrl, cancellationToken);

    public async Task<bool> DeleteSpeciesAsync(int id, CancellationToken cancellationToken = default)
    {
        var species = await _speciesRepository.GetByIdAsync(id, cancellationToken);
        if (species == null)
            return false;

        await _speciesRepository.DeleteAsync(species, cancellationToken);
        return true;
    }
}

