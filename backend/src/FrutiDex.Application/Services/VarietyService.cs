using FrutiDex.Application.Common.Mappings;
using FrutiDex.Application.Dtos.Variety;
using FrutiDex.Application.Interfaces;
using FrutiDex.Domain.Entities;
using FrutiDex.Domain.Entities.Translations;
using FrutiDex.Domain.Enums;

namespace FrutiDex.Application.Services;

public class VarietyService : IVarietyService
{
    private readonly IVarietyRepository _varietyRepository;
    private readonly ISpeciesRepository _speciesRepository;

    public VarietyService(IVarietyRepository varietyRepository, ISpeciesRepository speciesRepository)
    {
        _varietyRepository = varietyRepository;
        _speciesRepository = speciesRepository;
    }

    public async Task<VarietyResponseDto?> GetVarietyByIdAsync(int id, string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var variety = await _varietyRepository.GetByIdAsync(id, cancellationToken);
        return variety?.ToDto(languageCode);
    }

    public async Task<IReadOnlyList<VarietyResponseDto>> GetAllVarietiesAsync(string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var varieties = await _varietyRepository.GetAllAsync(cancellationToken);
        return varieties.Select(v => v.ToDto(languageCode)).ToList();
    }

    public async Task<IReadOnlyList<VarietyResponseDto>> GetVarietiesBySpeciesAsync(int speciesId, string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var varieties = await _varietyRepository.GetBySpeciesIdAsync(speciesId, cancellationToken);
        return varieties.Select(v => v.ToDto(languageCode)).ToList();
    }

    public async Task<IReadOnlyList<VarietyResponseDto>> GetVarietiesByHarvestWeekAsync(int weekNumber, Hemisphere hemisphere, string languageCode = "es", CancellationToken cancellationToken = default)
    {
        var varieties = await _varietyRepository.GetByHarvestWeekAsync(weekNumber, hemisphere, cancellationToken);
        return varieties.Select(v => v.ToDto(languageCode)).ToList();
    }

    public async Task<VarietyResponseDto> CreateVarietyAsync(CreateVarietyRequestDto request, CancellationToken cancellationToken = default)
    {
        // Verificar que la especie padre exista
        var speciesExists = await _speciesRepository.ExistsAsync(request.SpeciesId, cancellationToken);
        if (!speciesExists)
        {
            throw new KeyNotFoundException($"La especie con ID {request.SpeciesId} no existe.");
        }

        var variety = request.ToEntity();
        var created = await _varietyRepository.AddAsync(variety, cancellationToken);
        return created.ToDto();
    }

    public async Task<VarietyResponseDto?> UpdateVarietyAsync(int id, UpdateVarietyRequestDto request, CancellationToken cancellationToken = default)
    {
        var existing = await _varietyRepository.GetByIdAsync(id, cancellationToken);
        if (existing == null)
            return null;

        existing.Name = request.Name;
        existing.BreederOrigin = request.BreederOrigin;
        existing.BrixMin = request.BrixMin;
        existing.BrixMax = request.BrixMax;
        existing.AcidityLevel = request.AcidityLevel;
        existing.CaliberStandard = request.CaliberStandard;
        existing.HexColorSample = request.HexColorSample;
        if (!string.IsNullOrWhiteSpace(request.ImageUrl))
        {
            existing.ImageUrl = request.ImageUrl;
        }
        existing.UpdatedAt = DateTime.UtcNow;

        // Actualizar traducciones
        foreach (var translationDto in request.Translations)
        {
            var existingTranslation = existing.Translations
                .FirstOrDefault(t => t.LanguageCode.Equals(translationDto.LanguageCode, StringComparison.OrdinalIgnoreCase));

            if (existingTranslation != null)
            {
                existingTranslation.Description = translationDto.Description;
                existingTranslation.SkinColorDescription = translationDto.SkinColorDescription;
            }
            else
            {
                existing.Translations.Add(new VarietyTranslation
                {
                    VarietyId = existing.Id,
                    LanguageCode = translationDto.LanguageCode.ToLower(),
                    Description = translationDto.Description,
                    SkinColorDescription = translationDto.SkinColorDescription
                });
            }
        }

        // Reemplazar ventanas de cosecha si se envían nuevas
        if (request.HarvestWindows.Any())
        {
            existing.HarvestWindows.Clear();
            foreach (var hwDto in request.HarvestWindows)
            {
                existing.HarvestWindows.Add(new HarvestWindow
                {
                    VarietyId = existing.Id,
                    StartWeek = hwDto.StartWeek,
                    EndWeek = hwDto.EndWeek,
                    Hemisphere = hwDto.Hemisphere,
                    Country = hwDto.Country,
                    RegionName = hwDto.RegionName
                });
            }
        }

        await _varietyRepository.UpdateAsync(existing, cancellationToken);
        return existing.ToDto();
    }

    public Task<bool> UpdateImageUrlAsync(int id, string imageUrl, CancellationToken cancellationToken = default)
        => _varietyRepository.UpdateImageUrlAsync(id, imageUrl, cancellationToken);

    public async Task<bool> DeleteVarietyAsync(int id, CancellationToken cancellationToken = default)
    {
        var variety = await _varietyRepository.GetByIdAsync(id, cancellationToken);
        if (variety == null)
            return false;

        await _varietyRepository.DeleteAsync(variety, cancellationToken);
        return true;
    }
}

